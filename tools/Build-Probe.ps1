param(
    [string]$Sdk = "$env:LOCALAPPDATA\Android\Sdk",
    [string]$OutputDirectory = (Join-Path $PSScriptRoot '..\dist')
)
$ErrorActionPreference = 'Stop'
$taskRoot = Split-Path $PSScriptRoot -Parent
$probeRoot = Join-Path $taskRoot 'cas-probe'
$stage = Join-Path $taskRoot 'analysis\probe-build'
$buildTools = Join-Path $Sdk 'build-tools\35.0.0'
$androidJar = Join-Path $Sdk 'platforms\android-35\android.jar'
$keyDirectory = Join-Path $taskRoot '.signing'
$keyPath = Join-Path $keyDirectory 'cas-development.keystore'
New-Item -ItemType Directory -Force -Path $stage,(Join-Path $stage 'classes'),(Join-Path $stage 'dex'),$OutputDirectory,$keyDirectory | Out-Null
function Invoke-Checked([string]$Executable, [string[]]$Arguments) {
    & $Executable @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Executable failed with exit code $LASTEXITCODE" }
}
Invoke-Checked (Join-Path $buildTools 'aapt2.exe') @('compile','--dir',(Join-Path $probeRoot 'res'),'-o',(Join-Path $stage 'resources.zip'))
Invoke-Checked (Join-Path $buildTools 'aapt2.exe') @('link','-o',(Join-Path $stage 'resources.apk'),'--manifest',(Join-Path $probeRoot 'AndroidManifest.xml'),'-I',$androidJar,(Join-Path $stage 'resources.zip'))
$javaSources = @(Get-ChildItem (Join-Path $probeRoot 'src') -Filter '*.java' -Recurse | ForEach-Object { $_.FullName })
Invoke-Checked 'javac' (@('--release','8','-encoding','UTF-8','-classpath',$androidJar,'-d',(Join-Path $stage 'classes')) + $javaSources)
Invoke-Checked 'jar' @('cf',(Join-Path $stage 'probe.jar'),'-C',(Join-Path $stage 'classes'),'.')
Invoke-Checked (Join-Path $buildTools 'd8.bat') @('--release','--min-api','29','--lib',$androidJar,'--output',(Join-Path $stage 'dex'),(Join-Path $stage 'probe.jar'))
Copy-Item -LiteralPath (Join-Path $stage 'resources.apk') -Destination (Join-Path $stage 'unsigned.apk')
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::Open((Join-Path $stage 'unsigned.apk'), [IO.Compression.ZipArchiveMode]::Update)
try { [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive,(Join-Path $stage 'dex\classes.dex'),'classes.dex') | Out-Null }
finally { $archive.Dispose() }
Invoke-Checked (Join-Path $buildTools 'zipalign.exe') @('-f','4',(Join-Path $stage 'unsigned.apk'),(Join-Path $stage 'aligned.apk'))
if (-not (Test-Path -LiteralPath $keyPath)) {
    Invoke-Checked 'keytool' @('-genkeypair','-keystore',$keyPath,'-storepass','android','-keypass','android','-alias','cas-dev','-keyalg','RSA','-keysize','2048','-validity','10000','-dname','CN=CAS Camera Development','-noprompt')
}
$destination = Join-Path $OutputDirectory 'cas-camera-probe-0.2.0.apk'
Invoke-Checked (Join-Path $buildTools 'apksigner.bat') @('sign','--ks',$keyPath,'--ks-key-alias','cas-dev','--ks-pass','pass:android','--key-pass','pass:android','--out',$destination,(Join-Path $stage 'aligned.apk'))
Invoke-Checked (Join-Path $buildTools 'apksigner.bat') @('verify','--verbose',$destination)
Invoke-Checked (Join-Path $buildTools 'zipalign.exe') @('-c','4',$destination)
Get-FileHash -Algorithm SHA256 -LiteralPath $destination
