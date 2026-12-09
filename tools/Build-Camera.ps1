param(
    [string]$Sdk = "$env:LOCALAPPDATA\Android\Sdk",
    [string]$BaseApk = (Join-Path $PSScriptRoot '..\downloads\Leica-R1-e.apk'),
    [string]$OutputName = 'Leica-R1-e-cas-local.apk',
    [switch]$IncludeCpu = $true,
    [switch]$MonopanBridge,
    [string[]]$SpillClasses = @('Lu6/f;','Lj9/e;','LT3/a;','LH4/c0;','Lcom/android/camera/data/data/i;','LB2/c;','LH4/Z;')
)
$ErrorActionPreference = 'Stop'
if (-not $IncludeCpu) { throw 'Current cas style patch requires the CPU helper and model assets' }
$taskRoot = Split-Path $PSScriptRoot -Parent
$buildName = [IO.Path]::GetFileNameWithoutExtension($OutputName)
if ([IO.Path]::GetFileName($OutputName) -ne $OutputName -or -not $OutputName.EndsWith('.apk')) { throw 'OutputName must be a plain APK filename' }
$stage = Join-Path $taskRoot ("analysis\build-" + $buildName + '-' + [Guid]::NewGuid().ToString('N'))
$dexDirectory = Join-Path $stage 'base-dex'
$patchDirectory = Join-Path $stage 'replacements'
$classDirectory = Join-Path $stage 'tools'
$buildTools = Join-Path $Sdk 'build-tools\35.0.0'
$apktool = Join-Path $PSScriptRoot 'apktool_3.0.3.jar'
$keyPath = Join-Path $taskRoot '.signing\cas-development.keystore'
$distribution = Join-Path $taskRoot 'dist'
$patchSource = Join-Path $taskRoot 'patches\smali'
$entryReport = Join-Path $distribution ($buildName + '-entries.json')
$cpuRoot = Join-Path $taskRoot 'cas-cpu'
function Invoke-Checked([string]$Executable, [string[]]$Arguments) {
    & $Executable @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Executable failed with exit code $LASTEXITCODE" }
}
if ((Get-FileHash -LiteralPath $BaseApk -Algorithm SHA256).Hash.ToLowerInvariant() -ne '2cb062b7021b42e5ad284026d5f220d73057c38a2cbfe859f59783f48192b7bb') { throw 'Incorrect base APK' }
if (-not (Test-Path -LiteralPath $keyPath)) { throw 'Run Build-Probe.ps1 first to initialize the local development signing key' }
New-Item -ItemType Directory -Force -Path $stage,$dexDirectory,$patchDirectory,$classDirectory,$distribution | Out-Null
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $BaseApk))
try {
    foreach ($entry in $archive.Entries) {
        if ($entry.FullName -match '^classes[0-9]*\.dex$') {
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry,(Join-Path $dexDirectory $entry.Name),$true)
        }
    }
} finally { $archive.Dispose() }
$dexTools = Join-Path $taskRoot 'Leica-Instant-for-haotian\tools\DexTools.java'
Invoke-Checked 'javac' @('-encoding','UTF-8','-cp',$apktool,'-d',$classDirectory,$dexTools,(Join-Path $PSScriptRoot 'InspectCameraDex.java'),(Join-Path $PSScriptRoot 'PatchCameraDex.java'))
$classpath = "$apktool;$classDirectory"
Invoke-Checked 'java' @('-Xmx2g','-cp',$classpath,'InspectCameraDex',$dexDirectory,(Join-Path $stage 'helpers'))
$inventory = [Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
foreach ($line in Get-Content -LiteralPath (Join-Path $stage 'helpers\inventory.tsv')) {
    $parts = $line.Split("`t")
    $inventory[$parts[1]] = $parts[0]
}
$patchGroups = @{}
foreach ($source in Get-ChildItem -LiteralPath $patchSource -Filter '*.smali' -Recurse) {
    $declaration = Get-Content -LiteralPath $source.FullName | Where-Object { $_ -match '^\.class ' } | Select-Object -First 1
    $descriptor = ($declaration -split ' ')[-1]
    if ($descriptor -eq 'Lorg/haotian/leicaport/CasCompat;') { $dexName = 'classes12.dex' }
    elseif ($descriptor -in @('Lr2/v;', 'Lp7/g;')) { $dexName = 'classes.dex' }
    elseif ($inventory.ContainsKey($descriptor)) { $dexName = $inventory[$descriptor] }
    else { throw "Unknown replacement class $descriptor" }
    if (-not $patchGroups.ContainsKey($dexName)) {
        $patchGroups[$dexName] = Join-Path $stage ('sources-' + $dexName + '-' + [Guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $patchGroups[$dexName] | Out-Null
    }
    $flatName = [Convert]::ToHexString([Text.Encoding]::UTF8.GetBytes($descriptor)) + '.smali'
    Copy-Item -LiteralPath $source.FullName -Destination (Join-Path $patchGroups[$dexName] $flatName)
}
foreach ($dexName in $patchGroups.Keys | Sort-Object) {
    $dexArgs = @('-Xmx2g','-cp',$classpath,'PatchCameraDex',(Join-Path $dexDirectory $dexName),$patchGroups[$dexName],(Join-Path $patchDirectory $dexName))
    # The original primary DEX already has 65,536 method references. Move the
    # two patched lens host classes once, with cross-DEX inventory/body checks.
    if ($dexName -eq 'classes.dex') {
        $dexArgs += @((Join-Path $patchDirectory 'classes17.dex'),($SpillClasses -join ','))
    }
    Invoke-Checked 'java' $dexArgs
}
$nativeArgs = @('-3',(Join-Path $taskRoot 'patches\patch_native_watchdogs.py'),'--base-apk',$BaseApk,'--output',$patchDirectory)
if ($MonopanBridge) {
    & (Join-Path $PSScriptRoot 'Build-MonopanRunner.ps1')
    if (-not $?) { throw 'Monopan bridge build failed' }
    $nativeArgs += @('--monopan-bridge',(Join-Path $taskRoot 'analysis\monopan-runner-build\libmonopan_runner.so'))
}
Invoke-Checked 'py' $nativeArgs
$repackArgs = @('-3',(Join-Path $PSScriptRoot 'repack_camera.py'),$BaseApk,$patchDirectory,(Join-Path $stage 'unsigned.apk'),'--report',$entryReport)
if ($IncludeCpu) {
    & (Join-Path $cpuRoot 'build.ps1') -Sdk $Sdk
    if (-not $?) { throw 'CPU helper build failed' }
    $repackArgs += @('--cpu-dir',$cpuRoot)
}
Invoke-Checked 'py' $repackArgs
Invoke-Checked (Join-Path $buildTools 'zipalign.exe') @('-f','4',(Join-Path $stage 'unsigned.apk'),(Join-Path $stage 'aligned.apk'))
$destination = Join-Path $distribution $OutputName
Invoke-Checked (Join-Path $buildTools 'apksigner.bat') @('sign','--ks',$keyPath,'--ks-key-alias','cas-dev','--ks-pass','pass:android','--key-pass','pass:android','--out',$destination,(Join-Path $stage 'aligned.apk'))
Invoke-Checked (Join-Path $buildTools 'apksigner.bat') @('verify','--verbose',$destination)
Invoke-Checked (Join-Path $buildTools 'zipalign.exe') @('-c','4',$destination)
Get-FileHash -LiteralPath $destination -Algorithm SHA256
$sourceFiles = @($dexTools, (Join-Path $PSScriptRoot 'InspectCameraDex.java'), (Join-Path $PSScriptRoot 'PatchCameraDex.java'), (Join-Path $PSScriptRoot 'Build-Camera.ps1'), (Join-Path $PSScriptRoot 'repack_camera.py'), (Join-Path $taskRoot 'patches\patch_native_watchdogs.py')) + @(Get-ChildItem -LiteralPath $patchSource -Filter '*.smali' -Recurse | ForEach-Object { $_.FullName })
if ($IncludeCpu) {
    $sourceFiles += @((Join-Path $cpuRoot 'build.ps1'), (Join-Path $cpuRoot 'ort_manifest.json')) + @(Get-ChildItem -LiteralPath (Join-Path $cpuRoot 'smali') -Filter '*.smali' -Recurse | ForEach-Object { $_.FullName }) + @(Get-ChildItem -LiteralPath (Join-Path $cpuRoot 'src') -Filter '*.java' -Recurse | ForEach-Object { $_.FullName })
}
if ($MonopanBridge) {
    $sourceFiles += @((Join-Path $PSScriptRoot 'Build-MonopanRunner.ps1')) + @(Get-ChildItem -LiteralPath (Join-Path $taskRoot 'patches\native') -File | Where-Object { $_.Extension -in '.c','.h' } | ForEach-Object { $_.FullName })
}
$sourceHashes = [ordered]@{}
foreach ($sourcePath in $sourceFiles | Sort-Object) {
    $relativePath = [IO.Path]::GetRelativePath($taskRoot, $sourcePath).Replace('\','/')
    $sourceHashes[$relativePath] = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash.ToLowerInvariant()
}
[ordered]@{
    apk = $OutputName
    apk_sha256 = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant()
    base_sha256 = (Get-FileHash -LiteralPath $BaseApk -Algorithm SHA256).Hash.ToLowerInvariant()
    stage = $stage
    sources_sha256 = $sourceHashes
    entry_report = $entryReport
    cpu_models_included = [bool]$IncludeCpu
    monopan_bridge_included = [bool]$MonopanBridge
} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $distribution ($buildName + '-build.json')) -Encoding utf8
