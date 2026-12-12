# Source provenance and licensing scope

This repository publishes the Mi 10 Ultra (`cas`) adaptation sources and build tools. It is not a complete camera implementation built entirely from original source.

## Upstream MIT tools

`Leica-Instant-for-haotian/tools/DexTools.java` comes from [Arimacose/Leica-Instant-for-haotian](https://github.com/Arimacose/Leica-Instant-for-haotian), commit `88bb3d1ee87ff32d42d086b3101f827761f4d6fd`. Its original MIT license and licensing scope are retained alongside it. This grant applies to the upstream material identified by that project, not to the complete APK.

## Adaptation and donor material

`patches/smali/org/haotian/palette/Haptics.smali` retains the published upstream `Haptics.java` implementation from that same commit, with a CAS-only dispatch added. `cas-cpu/src/org/haotian/leicaport/CasHaptics.java` follows its system/View settings and 60 ms debounce contract with a public Android implementation. The upstream helper's MIT notice is retained in `Leica-Instant-for-haotian/LICENSE`. This scoped attribution does not apply an MIT license to the underlying native camera classes patched in `Br/e.smali`.

The Smali patches include modifications to classes from the original camera APK. The CPU compatibility layer includes material adapted from the separately supplied 3.1.0 APK. Publication here does not establish a new license grant for the underlying third-party camera implementation, algorithms, native libraries, models, artwork, or trademarks. Do not infer a blanket MIT license from the upstream tools directory.

The exact historical APK and source hashes are documented in `docs/build11-provenance.json`; model provenance is recorded in `cas-cpu/ort_manifest.json`. Build documentation describes how to supply and verify local inputs. Proprietary APKs, model weights, native binaries and signing keys are not included in this repository.
