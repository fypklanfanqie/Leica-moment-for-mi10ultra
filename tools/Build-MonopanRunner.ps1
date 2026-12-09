#requires -Version 7.0
param(
    [string]$Ndk = "$env:LOCALAPPDATA\Android\Sdk\ndk\26.1.10909125",
    [string]$BaseApk = (Join-Path $PSScriptRoot '..\downloads\Leica-R1-e.apk'),
    [string]$Output = (Join-Path $PSScriptRoot '..\analysis\monopan-runner-build\libmonopan_runner.so')
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$source = Join-Path $root 'patches\native\monopan_bridge.c'
$header = Join-Path $root 'patches\native\monopan_protocol.h'
$expected = '917e9aa5d309b52e50770139cfad732e63cdb706c460df9d4048ff11092e67c3'
if ((Get-FileHash -LiteralPath $BaseApk -Algorithm SHA256).Hash.ToLowerInvariant() -ne '2cb062b7021b42e5ad284026d5f220d73057c38a2cbfe859f59783f48192b7bb') { throw 'Incorrect original R1-e APK' }
$bin = Join-Path $Ndk 'toolchains\llvm\prebuilt\windows-x86_64\bin'
New-Item -ItemType Directory -Path (Split-Path $Output -Parent) -Force | Out-Null
$temporary = Join-Path (Split-Path $Output -Parent) 'compiler-temp'
New-Item -ItemType Directory -Path $temporary -Force | Out-Null
$previousTemp, $previousTmp = $env:TEMP, $env:TMP
try {
    $env:TEMP = $temporary
    $env:TMP = $temporary
    & (Join-Path $bin 'aarch64-linux-android29-clang.cmd') '-std=c11' '-O2' '-Wall' '-Wextra' '-Werror' '-fPIE' '-pie' '-fstack-protector-strong' '-Wl,-z,relro,-z,now,-z,max-page-size=16384' $source '-ldl' '-o' $Output
    if ($LASTEXITCODE -ne 0) { throw 'Monopan runner compile failed' }
} finally {
    $env:TEMP = $previousTemp
    $env:TMP = $previousTmp
}
if ((Get-FileHash -LiteralPath $Output -Algorithm SHA256).Hash.ToLowerInvariant() -ne $expected) { throw 'Compiled runner differs from reviewed exact artifact' }
# The shared native patcher verifies original runner/algorithm/parameter hashes,
# the init protocol constants and the new ELF before emitting any replacement.
$audit = Join-Path (Split-Path $Output -Parent) ('validation-' + [Guid]::NewGuid().ToString('N'))
& py '-3' (Join-Path $root 'patches\patch_native_watchdogs.py') '--base-apk' $BaseApk '--output' (Join-Path $audit 'replacements') '--monopan-bridge' $Output
if ($LASTEXITCODE -ne 0) { throw 'Monopan runner baseline/protocol/ELF verification failed' }
$hashes = [ordered]@{}
foreach ($path in @($source, $header, $PSCommandPath, (Join-Path $root 'patches\patch_native_watchdogs.py'))) {
    $hashes[[IO.Path]::GetRelativePath($root,$path).Replace('\','/')] = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
}
[ordered]@{artifact=$Output; compiled_sha256=$expected; sources_sha256=$hashes; audit=$audit; device_test_performed=$false} | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath ($Output + '.build.json') -Encoding utf8
Get-FileHash -LiteralPath $Output -Algorithm SHA256
