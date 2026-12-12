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
$dexTools = Join-Path $taskRoot 'Leica-Instant-for-haotian\tools\DexTools.java'
$generatedCpuSources = @(
    (Join-Path $cpuRoot 'smali\org\haotian\leicaport\CasOrtSupport.smali'),
    (Join-Path $cpuRoot 'smali\org\haotian\leicaport\CasProgressNotification.smali'),
    (Join-Path $cpuRoot 'smali\org\haotian\leicaport\CasHaptics.smali'))
function Invoke-Checked([string]$Executable, [string[]]$Arguments) {
    & $Executable @Arguments
    if ($LASTEXITCODE -ne 0) { throw "$Executable failed with exit code $LASTEXITCODE" }
}
function Get-BuildSourceFiles {
    $files = @($dexTools, $PSCommandPath,
        (Join-Path $PSScriptRoot 'InspectCameraDex.java'),
        (Join-Path $PSScriptRoot 'PatchCameraDex.java'),
        (Join-Path $PSScriptRoot 'repack_camera.py'),
        (Join-Path $taskRoot 'patches\patch_native_watchdogs.py'))
    $files += @(Get-ChildItem -LiteralPath $patchSource -Filter '*.smali' -File -Recurse | ForEach-Object { $_.FullName })
    if ($IncludeCpu) {
        $files += @((Join-Path $cpuRoot 'Build.ps1'), (Join-Path $cpuRoot 'AssembleCpu.java'),
            (Join-Path $cpuRoot 'ort_manifest.json'), (Join-Path $PSScriptRoot 'DumpDexClasses.java'))
        # Build.ps1 generates the Java adapters as Smali classes.
        $files += @(Get-ChildItem -LiteralPath (Join-Path $cpuRoot 'smali') -Filter '*.smali' -File -Recurse |
            Where-Object { $_.FullName -notin $generatedCpuSources } | ForEach-Object { $_.FullName })
        $files += @(Get-ChildItem -LiteralPath (Join-Path $cpuRoot 'src') -Filter '*.java' -File -Recurse | ForEach-Object { $_.FullName })
    }
    if ($MonopanBridge) {
        $files += (Join-Path $PSScriptRoot 'Build-MonopanRunner.ps1')
        $files += @(Get-ChildItem -LiteralPath (Join-Path $taskRoot 'patches\native') -File |
            Where-Object { $_.Extension -in '.c','.h' } | ForEach-Object { $_.FullName })
    }
    $files | Sort-Object -Unique
}
function Get-SourceHashes([string[]]$Paths) {
    $hashes = [ordered]@{}
    foreach ($sourcePath in $Paths) {
        $relativePath = [IO.Path]::GetRelativePath($taskRoot, $sourcePath).Replace('\','/')
        $hashes[$relativePath] = (Get-FileHash -LiteralPath $sourcePath -Algorithm SHA256).Hash.ToLowerInvariant()
    }
    return $hashes
}
function Assert-BuildSourcesUnchanged([string]$Checkpoint) {
    # Check inventory too: a newly added class must not enter a nested assembler
    # without appearing in the original provenance record.
    $currentFiles = @(Get-BuildSourceFiles)
    if (@(Compare-Object -ReferenceObject $sourceFiles -DifferenceObject $currentFiles).Count -ne 0) {
        throw "Source inventory changed during build ($Checkpoint); start a fresh build"
    }
    $currentHashes = Get-SourceHashes $sourceFiles
    foreach ($relativePath in $sourceHashes.Keys) {
        if ($currentHashes[$relativePath] -ne $sourceHashes[$relativePath]) {
            throw "Source changed during build ($Checkpoint): $relativePath; start a fresh build"
        }
    }
    if ((Get-FileHash -LiteralPath $BaseApk -Algorithm SHA256).Hash.ToLowerInvariant() -ne $baseHash) {
        throw "Base APK changed during build ($Checkpoint); start a fresh build"
    }
    foreach ($relativePath in $generatedSourceHashes.Keys) {
        $generatedPath = Join-Path $taskRoot $relativePath
        if ((Get-FileHash -LiteralPath $generatedPath -Algorithm SHA256).Hash.ToLowerInvariant() -ne $generatedSourceHashes[$relativePath]) {
            throw "Generated source changed after assembly ($Checkpoint): $relativePath; start a fresh build"
        }
    }
}
$baseHash = (Get-FileHash -LiteralPath $BaseApk -Algorithm SHA256).Hash.ToLowerInvariant()
if ($baseHash -ne '2cb062b7021b42e5ad284026d5f220d73057c38a2cbfe859f59783f48192b7bb') { throw 'Incorrect base APK' }
if (-not (Test-Path -LiteralPath $keyPath)) { throw 'Run Build-Probe.ps1 first to initialize the local development signing key' }
New-Item -ItemType Directory -Force -Path $stage,$dexDirectory,$patchDirectory,$classDirectory,$distribution | Out-Null
# Capture actual source inputs before any compiler/assembler runs. Never replace
# these hashes with a later view of a concurrently edited working tree.
$sourceFiles = @(Get-BuildSourceFiles)
$sourceHashes = Get-SourceHashes $sourceFiles
$sourceCaptureUtc = [DateTimeOffset]::UtcNow.ToString('o')
$generatedSourceHashes = [ordered]@{}
[ordered]@{ captured_utc = $sourceCaptureUtc; sources_sha256 = $sourceHashes } |
    ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $stage 'sources-before-build.json') -Encoding utf8
Assert-BuildSourcesUnchanged 'before compilation'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $BaseApk))
try {
    foreach ($entry in $archive.Entries) {
        if ($entry.FullName -match '^classes[0-9]*\.dex$') {
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry,(Join-Path $dexDirectory $entry.Name),$true)
        }
    }
} finally { $archive.Dispose() }
Invoke-Checked 'javac' @('-encoding','UTF-8','-cp',$apktool,'-d',$classDirectory,$dexTools,(Join-Path $PSScriptRoot 'InspectCameraDex.java'),(Join-Path $PSScriptRoot 'PatchCameraDex.java'))
$classpath = "$apktool;$classDirectory"
Invoke-Checked 'java' @('-Xmx2g','-cp',$classpath,'InspectCameraDex',$dexDirectory,(Join-Path $stage 'helpers'))
$inventory = [Collections.Generic.Dictionary[string,string]]::new([StringComparer]::Ordinal)
foreach ($line in Get-Content -LiteralPath (Join-Path $stage 'helpers\inventory.tsv')) {
    $parts = $line.Split("`t")
    $inventory[$parts[1]] = $parts[0]
}
$patchGroups = @{}
foreach ($source in $sourceFiles | Where-Object { $_.StartsWith($patchSource + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase) } | Get-Item) {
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
    $generatedSourceHashes = Get-SourceHashes $generatedCpuSources
    $repackArgs += @('--cpu-dir',$cpuRoot)
}
Invoke-Checked 'py' $repackArgs
Invoke-Checked (Join-Path $buildTools 'zipalign.exe') @('-f','4',(Join-Path $stage 'unsigned.apk'),(Join-Path $stage 'aligned.apk'))
$destination = Join-Path $distribution $OutputName
Assert-BuildSourcesUnchanged 'before signing'
$signedStage = Join-Path $stage 'signed.apk'
Invoke-Checked (Join-Path $buildTools 'apksigner.bat') @('sign','--ks',$keyPath,'--ks-key-alias','cas-dev','--ks-pass','pass:android','--key-pass','pass:android','--out',$signedStage,(Join-Path $stage 'aligned.apk'))
Invoke-Checked (Join-Path $buildTools 'apksigner.bat') @('verify','--verbose',$signedStage)
Invoke-Checked (Join-Path $buildTools 'zipalign.exe') @('-c','4',$signedStage)
Assert-BuildSourcesUnchanged 'after signing and verification'
# Only publish a signed artifact once its source provenance is still valid.
Move-Item -LiteralPath $signedStage -Destination $destination -Force
if (Test-Path -LiteralPath ($signedStage + '.idsig')) {
    Move-Item -LiteralPath ($signedStage + '.idsig') -Destination ($destination + '.idsig') -Force
}
Get-FileHash -LiteralPath $destination -Algorithm SHA256
[ordered]@{
    apk = $OutputName
    apk_sha256 = (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash.ToLowerInvariant()
    base_sha256 = $baseHash
    stage = $stage
    sources_sha256 = $sourceHashes
    sources_captured_utc = $sourceCaptureUtc
    sources_verified_unchanged = $true
    generated_sources_sha256 = $generatedSourceHashes
    entry_report = $entryReport
    cpu_models_included = [bool]$IncludeCpu
    monopan_bridge_included = [bool]$MonopanBridge
} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $distribution ($buildName + '-build.json')) -Encoding utf8
