param([string]$Sdk = "$env:LOCALAPPDATA\Android\Sdk")
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$taskRoot = Split-Path $root -Parent
$apktool = Join-Path $taskRoot 'tools\apktool_3.0.3.jar'
$javaOut = Join-Path $root 'build\java'
$dexOut = Join-Path $root 'build\dex'
$toolsOut = Join-Path $root 'build\tools'
$androidJar = Join-Path $Sdk 'platforms\android-35\android.jar'
New-Item -ItemType Directory -Force -Path $javaOut,$dexOut,$toolsOut | Out-Null
function Checked([string]$exe, [string[]]$argv) {
    & $exe @argv
    if ($LASTEXITCODE -ne 0) { throw "$exe failed with exit $LASTEXITCODE" }
}
$javaSources = @((Join-Path $root 'src\org\haotian\leicaport\CasOrtSupport.java'), (Join-Path $root 'src\org\haotian\leicaport\CasProgressNotification.java'), (Join-Path $root 'src\org\haotian\leicaport\CasHaptics.java'))
Checked 'javac' (@('--release','8','-encoding','UTF-8','-classpath',$androidJar,'-d',$javaOut) + $javaSources)
$compiledClasses = @(Get-ChildItem -LiteralPath (Join-Path $javaOut 'org\haotian\leicaport') -Filter '*.class' | ForEach-Object { $_.FullName })
Checked (Join-Path $Sdk 'build-tools\35.0.0\d8.bat') (@('--release','--min-api','29','--lib',$androidJar,'--output',$dexOut) + $compiledClasses)
$dexTools = Join-Path $taskRoot 'Leica-Instant-for-haotian\tools\DexTools.java'
$dump = Join-Path $taskRoot 'tools\DumpDexClasses.java'
Checked 'javac' @('-encoding','UTF-8','-cp',$apktool,'-d',$toolsOut,$dexTools,$dump,(Join-Path $root 'AssembleCpu.java'))
$cp = "$apktool;$toolsOut"
Checked 'java' @('-cp',$cp,'DumpDexClasses',$dexOut,(Join-Path $root 'smali'),'Lorg/haotian/leicaport/CasOrtSupport;','Lorg/haotian/leicaport/CasProgressNotification;','Lorg/haotian/leicaport/CasHaptics;')
Checked 'java' @('-cp',$cp,'AssembleCpu',(Join-Path $root 'smali'),(Join-Path $root 'build\classes.dex'))
Get-FileHash -LiteralPath (Join-Path $root 'build\classes.dex') -Algorithm SHA256
