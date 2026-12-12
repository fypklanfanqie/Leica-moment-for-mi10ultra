# Build the Mi 10 Ultra adaptation

Run the commands below from the repository root in PowerShell 7 on Windows.
This checkout patches externally supplied APK components; it is not a complete
camera implementation built from source. See [LICENSING.md](../LICENSING.md)
for source and third-party component boundaries.

## Required tools

| Tool | Version / location |
| --- | --- |
| PowerShell | 7 or later (`pwsh`) |
| Java JDK | 17 or later; `java`, `javac`, `jar`, and `keytool` on `PATH` |
| Python | 3.8 or later, with the Windows `py -3` launcher |
| Android SDK platform | `platforms/android-35/android.jar` |
| Android SDK build tools | `build-tools/35.0.0` (`aapt2`, D8, zipalign, apksigner) |
| Android NDK | `26.1.10909125`, including the Windows LLVM toolchain |
| Apktool | `3.0.3`, saved as `tools/apktool_3.0.3.jar` |

Obtain Apktool from its [official release](https://github.com/iBotPeaches/Apktool/releases/tag/v3.0.3).
The expected JAR SHA-256 is
`dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423`.
SDK and NDK components can be installed using Android Studio's SDK Manager.

The PowerShell builders default to `$env:LOCALAPPDATA\Android\Sdk`; the native
builder defaults to its `ndk\26.1.10909125` subdirectory. Keep that layout for
the complete command below. `Build-Camera.ps1 -Sdk` changes the Java/packaging
SDK path; it does not forward that option to the nested native builder.
For a custom native tool directory, `patch_native_watchdogs.py --ndk-bin`
accepts the LLVM `bin` directory. Its automatic discovery checks
`ANDROID_NDK_HOME`, `ANDROID_NDK_ROOT`, `ANDROID_SDK_ROOT`, `ANDROID_HOME`, the
standard local SDK location, and `PATH`. `Build-MonopanRunner.ps1 -Ndk` accepts
a custom NDK root when invoked separately. Use the pinned NDK to retain the
reviewed native runner hash.

`Leica-Instant-for-haotian/tools/DexTools.java` is included with its upstream
MIT notice. Its source SHA-256 is
`7a6a49ba7552a7d560c6bd3cb8bf372bfb2bd048734e8041c623ebb390f1452d`
(upstream commit `88bb3d1ee87ff32d42d086b3101f827761f4d6fd`).

## Required local inputs

1. Download the original [Leica R1-e APK](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/download/R1-e/Leica-R1-e.apk)
   from its [release page](https://github.com/Arimacose/Leica-Instant-for-haotian/releases/tag/R1-e),
   and place it at `downloads/Leica-R1-e.apk`.
   Its SHA-256 must be
   `2cb062b7021b42e5ad284026d5f220d73057c38a2cbfe859f59783f48192b7bb`.
2. Supply the exact separate 3.1.0 donor APK used for the CPU models.
   Its SHA-256 must be
   `c5de608db2b1f169ae422bb6364343f16ebd1bf313f35979a78ddc5b591804c4`.
   This repository does not distribute that APK or its models. No verified
   public download URL is supplied; another APK with the same version label
   is not sufficient.

Import its four models using an explicit local path:

```powershell
py -3 .\tools\Import-CpuModels.py 'C:\path\to\donor-3.1.0.apk'
```

The importer checks the entire APK hash and every model's hash and byte count
against `cas-cpu/ort_manifest.json` before writing `cas-cpu/assets/ort_m9/`.
It extracts only `styletrans_low_864x1120.onnx`,
`styletrans_high_864x1120.onnx`, `colorfix_544x544.onnx`, and `selfie_seg.onnx`.
No other donor contents are copied. The repacker verifies these inputs again.

## Initialize a local signing key and build

```powershell
pwsh -NoProfile -File .\tools\Build-Probe.ps1
pwsh -NoProfile -File .\tools\Build-Camera.ps1 -MonopanBridge -OutputName 'Leica-R1-e-cas-local.apk'
```

The first command builds the diagnostic probe and creates
`.signing/cas-development.keystore` if it is absent. This development key uses
the local alias `cas-dev` and password `android`. Keep the key private and
reuse it for your subsequent upgrades. A newly generated key has a different
identity from previously distributed or locally installed builds; a matching
package name alone does not make those builds upgrade-compatible.

Pass `-MonopanBridge` to include the reviewed M3 namespace/ION bridge.
Omitting it selects the earlier loader experiment. The native compiler output
must match SHA-256
`917e9aa5d309b52e50770139cfad732e63cdb706c460df9d4048ff11092e67c3`;
the builder rejects other outputs. Native algorithm and M3 parameter assets
remain supplied by the pinned base APK.

The final signed APK and generated build/entry reports appear in `dist/`.
Temporary DEX, native audit files, and unsigned APKs appear in `analysis/`.
The build checks the base hash, replacement inventory, class ownership,
unmodified class bodies, unchanged APK entries, model hashes, native ELF
layout, alignment, and signature. It does not install the APK or perform a
phone test. A different local signing key and packaging metadata mean the
signed APK need not have the historical build11 hash.

Before compilation, `Build-Camera.ps1` records every source input in
`analysis/<build stage>/sources-before-build.json`. This includes the Java/Smali
patches, DEX tools, CPU assembler, native C/header inputs when selected, build
scripts, repacker, and CPU model manifest. It checks file inventory and hashes
again before signing and after signature/alignment verification. An added,
removed, or modified source aborts the build; the signed APK stays in the
temporary stage instead of being published to `dist/`.

The successful `*-build.json` report's `sources_sha256` contains those original
input hashes, with `sources_captured_utc` and `sources_verified_unchanged`.
`cas-cpu/smali/org/haotian/leicaport/CasOrtSupport.smali`,
`CasProgressNotification.smali`, and `CasHaptics.smali` are generated from their recorded Java sources
by the CPU build. Their digests are captured after assembly under
`generated_sources_sha256` and checked before publication; they are excluded
from the immutable input inventory. Keep the working tree unchanged throughout
each build. These guards compare snapshots at the stated checkpoints; they do
not freeze source files against edits that are reverted between checks.

`docs/build11-provenance.json` records the historical build11 artifact and
source hashes before publication tooling was added. It is a historical record,
not a hash manifest for later revisions. M10R speed and 0.5x switching still
require separate device verification; a successful build does not establish
those outcomes.

The build scripts, generated outputs, models, and signing keys are separate:
only source and documentation are tracked. Keep APKs, model files, reports,
logs, and keys out of commits.
