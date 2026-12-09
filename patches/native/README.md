# Optional cas Monopan bridge runner

Build the reviewed API 29 AArch64 executable with:

```powershell
pwsh -NoProfile -File tools/Build-MonopanRunner.ps1
```

Default output: `analysis/monopan-runner-build/libmonopan_runner.so`.
Required exact compiled SHA-256:
`917e9aa5d309b52e50770139cfad732e63cdb706c460df9d4048ff11092e67c3`.
The tool refuses another output hash and validates original R1-e runner,
algorithm, C++ dependency and M3 parameter hashes through the shared patcher.

To select this runner while generating the native replacement set:

```powershell
py -3 patches/patch_native_watchdogs.py --base-apk downloads/Leica-R1-e.apk --output <stage/replacements> --monopan-bridge analysis/monopan-runner-build/libmonopan_runner.so
```

Omitting `--monopan-bridge` retains the old one-instruction loader experiment.
The two watchdog library patches keep their previous exact output hashes.
The bridge option replaces the whole runner and records that fact, its input
path and compiled hash. It checks the new ELF/16 KiB alignment and the exact
168 original init parameter bytes instead of requiring the new ELF headers to
equal those of the old executable.

The source creates an isolated APK-library namespace, links only four standard
dependencies to default and OEM OpenCL/DSP RPC to exported `sphal`, then checks
that the exact observed absolute OpenCL path reuses the OEM function. It also
checks that `libion.so` resolves to the same OEM functions and performs a real
128 KiB DMA allocation, mmap/write/readback and resource release before init.
On cas Android 13, `sphal` resolves Ion from exported `vndk`; the bridge links
Ion directly to that observed owner because namespace links are not transitive. It does
not modify the OEM Monopan algorithm or any model/parameter asset. These are
internal ROM linker APIs, not a portable public NDK namespace API.

Original argv and exit codes are preserved. Input is packed NV21 (1.5 bytes per
pixel); output is only the Y plane (1 byte per pixel). Protocol reconstruction,
ROM export evidence, the 13 host tests and limitations are documented under
`analysis/monopan-bridge-experiment/README.md`. Host checks do not establish
Android namespace operation, Monopan inference or a successful motion photo.
