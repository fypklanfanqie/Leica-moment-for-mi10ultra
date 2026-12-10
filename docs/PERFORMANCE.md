# Full-model performance experiments

M10R keeps its Madrid grade, complete style-transfer and colorfix graphs, M10R warm parameters, and Madrid shading. These changes do not skip inference, resize the model inputs, change the 48 tile ranges, or change output dimensions/JPEG quality.

The historical build8 profile at 4000×3000 measured 9,098 ms for style transfer and 82,987 ms for colorfix. This is evidence for investigating colorfix, not a current speed measurement. Builds 9–11 already reuse input/output scratch arrays. They still call the bundled `OnnxTensor.getFloatBuffer()`, which allocates and copies 890,880 floats (3.39 MiB) for each colorfix result: 48 such arrays, approximately 163 MiB per photo.

## Pinned colorfix outputs

Each row worker now creates a direct input/output tensor pair through public `OnnxTensor.createTensor(OrtEnvironment, FloatBuffer, long[])`, then calls public `OrtSession.run(Map, Map)` with `x6` and pinned `y`. The unchanged graph fills `[1,3,544,544]`. The worker reads that buffer with the existing sanity check and existing conversion/crop methods. This removes the per-tile Java output copy and reuses the input/output tensor objects across that worker's eight columns. Both tensors close when the row worker exits; each result closes after the synchronous run. The bundled `Result.close()` checks `ownedByResult` and does not close caller-owned pinned tensors.

Tile rows still execute sequentially. The merged build15 source retains build13's input/output scratch arrays for the whole model session, shared with each sequential row worker; pinned tensors are created and closed per row. A row uses the previous row's committed 16-pixel halo; parallelizing entire rows changes model input. The existing optional two column workers remain controlled by `ort_par2.flag`. No new worker/session concurrency is enabled.

## Device validation switches

Create switches only in the app's external files directory, normally `/sdcard/Android/data/com.starry.leica/files/`, and restore their original presence after tests.

| Switch | Effect |
| --- | --- |
| `ort_pinned_off.flag` | Use the original tensor creation/output-copy API, retaining phase timing. |
| `ort_pinned_check.flag` | Override off; run each tile through pinned and original APIs with the identical input, compare all 890,880 float bit patterns, and fail the row on any difference. This doubles inference and is not a benchmark. |
| `ort_par2.flag` | Existing two column workers, unchanged; requires separate memory/timing comparison. |

Successful comparison requires 48 `PINNED_COMPARE_OK` lines, `COLORFIX_TIMING tiles=48 comparedTiles=48`, `ORT_OK`, `CPU_MODEL_OK`, and a saved/decodeable output image. Comparison mode also checks public `Result.isResultOwner(0)` is false. Setup failures log `PINNED_SETUP_FAILED`; comparison mode fails, while normal mode uses the original output API. A pinned run or shape failure fails the full CPU core and follows the existing source-preservation path.

For timing, remove comparison/off switches and compare with off on equivalent fixed inputs and thermal state. `COLORFIX_TIMING` splits worker time into input packing (`fillMs`), ORT run plus result retrieval (`runMs`), and sanity/crop/write (`outputMs`). With two workers these are sums across workers, not elapsed wall time. `ORT_OK` retains wall-clock `styleMs`, `colorfixMs`, and `totalMs`. Runtime sessions are created and closed per shot, so switches are read again on the next `apply`; there is no persistent session cache to invalidate.

## Verification boundary

The Java adapters compile and all five helper classes assemble, including the progress notification adapter. Static inspection confirms that the bundled runtime exposes the public pinned-output and ownership APIs. These checks do not prove the device JNI supports pinned outputs, image equality, memory stability, or faster processing; the comparison and timing runs above establish those separately. No speedup is claimed before those runs.

Host fake-ORT lifecycle check: PASS pinned 8-tile reuse, all-float comparison, mismatch rejection, caller-owned output lifetime, balanced closes, off path. This test uses stubs and does not substitute for device JNI validation.

## Processing notification

The `processLegendaryChained` entry starts one ongoing progress notification
before grading and clears it on both terminal returns and exceptions. It covers
M9/M10R CPU processing and the M3 native filter/monochrome path through the
final returned JPEG. CPU tiles report completed work through 90%; final color
and HDR stages finish at the outer boundary. These stage percentages do not
estimate remaining time and do not claim gallery persistence has completed.
Concurrent queued calls keep the shared notification until the last call exits.

The app's notification permission and the `Leica processing` channel must already
be enabled in Android settings. On Android 13 or later,
`android.permission.POST_NOTIFICATIONS` must be granted. The adapter does not
request that permission, open settings, or grant it through ADB; processing is
unchanged if notifications are disabled. Verify a visible progress notification
during a real shot and its removal after success and failure/source-preserving
fallback before claiming the notification works on a particular ROM.

## Build14 device results

On cas, real 0.5× and 0.6× shots saved and decoded at 4032×3024. The captured 0.6× run logged `ORT_OK`, `CPU_MODEL_OK`, `ORIGINAL_CORE_OK`, `COLORFIX_TIMING tiles=48`, and used the pinned output path without setup/run failure. It measured style 7,780 ms, colorfix 206,355 ms, total 215,797 ms. This is a completed run, not a controlled speed comparison or the all-float comparison mode. The system exposed an active determinate `leica_processing` notification and removed it after completion.

Build15 merges the previously published build13 allocation, worker-cleanup and FastMadrid scheduling changes with these pinned-output/progress changes. Its generated build report verifies the merged inputs, class inventory, unchanged entries, native/model hashes, signature and alignment. Build14 runtime results remain historical evidence.

Build16 retains that performance configuration and changes CAS JPEG encoding to
quality 100. No CPU frequency or worker-count increase is added. See
[BUILD16.md](BUILD16.md) for the encoding policy and pending device checks.
