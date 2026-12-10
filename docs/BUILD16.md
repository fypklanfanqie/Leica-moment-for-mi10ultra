# Build16: highest JPEG export quality

Build16 combines the build15 merge (0.5x controls, progress notifications,
pinned ONNX outputs, session scratch reuse and FastMadrid scheduling) with a
CAS-only JPEG export policy. File size is not used as a quality target.

## Encoding changes

`MadridPipeline.compress` now selects JPEG quality 100 immediately before
encoding on CAS. This runs after the original FastMadrid path, which previously
overrode the requested quality 95 with 96 when shading succeeded. The same
policy covers `MadridPipeline.intermediate` when it actually encodes bytes and
the `MadridShader.applyToJpeg` fallback, previously quality 96. The enabled
in-memory intermediate path still returns the bitmap without JPEG encoding.
Non-CAS encoding and non-JPEG formats retain their original behavior.

JPEG quality 100 is still lossy. This change reduces additional quantization;
it cannot recover detail already lost during capture, focus, motion, sensor
processing, or model inference. It does not establish that quantization caused
the reported blur. The historical capture log requested JPEG quality 96; this
change does not alter the Camera2 capture request.

The model's existing 4096x3072 processing ceiling remains. Historical build14
inputs were 4032x3024 and did not trigger its resize path. Replacing that path
requires separate coordinate and edge-detail validation. The current stock
reference is from the main camera and cannot establish ultrawide image quality.

## Lens and performance scope

0.5x and 0.6x use the verified physical ultrawide ID3 with local zoom 1.0 and
1.2. A second independent ultrawide sensor has not been identified through
the available HAL inventory. See [ULTRAWIDE.md](ULTRAWIDE.md).

The default remains four XNNPACK intra-op threads and one tile worker.
Historical runs measured about 216 seconds at 4/1 and 295 seconds at 2/2;
these are separate device runs, not a controlled benchmark. Build16 adds no
CPU frequency override and does not claim a measured speed improvement over
build14. See [PERFORMANCE.md](PERFORMANCE.md).

## Build and validation

```powershell
pwsh -NoProfile -File tools/Build-Camera.ps1 -MonopanBridge -OutputName 'Leica-R1-e-cas-experimental-16-quality.apk'
```

The builder checks the pinned base APK and models, exact DEX class changes,
unchanged class bodies, duplicate class definitions, APK entries, native
libraries, immutable source hashes, APK signature and alignment. Both new
patch files replace existing classes in classes11.dex/classes14.dex; no
additional class or runtime dependency is introduced.

The completed build passed those checks and retained the previous signing
certificate. A host check interpreted the actual Smali branches through the
encoding boundary with framework stubs: 432 final-encoding cases, 432
intermediate cases and 8 shader-fallback cases passed. This verifies branch
selection and state handling, not Android encoder output. Artifact and source
hashes are recorded in [build16-provenance.json](build16-provenance.json).

Build16 is a prerelease. The phone is currently disconnected, so installation,
JPEG quantization tables, final image detail, memory use and processing time
must still be checked on the device. Previous build14 device results are
historical evidence and do not constitute a build16 regression test.
