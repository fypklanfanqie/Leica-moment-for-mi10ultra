# build13: lens zoom state and CPU allocation

## Physical lens selection

build11 device logs showed a successful ID 3 preview session after choosing
0.6x, followed by initialization resetting the global zoom to 1.0. The app
then requested local zoom 1.6667 on the ultra-wide sensor and selected the
1x button. This was a zoom-state error after opening the lens.

The CAS rear-mode zoom manager now initializes from the accepted global zoom,
falling back to the optical base of the opened physical lens when necessary:
ID 3 = 0.6, ID 0 = 1, ID 2 = 2, ID 4 = 5. Physical requests still receive
global zoom divided by that optical base. The label remains 0.6x.

A new preflight rejects a busy physical switch before the parent manager can
persist its requested zoom. This allows a later retry of the same request.
The existing final busy checks remain in place; same-lens digital zoom keeps
the parent processing path. Button selection after a rejected request still
needs device regression coverage.

## Complete model processing

The style, person segmentation and 48 colorfix tiles remain enabled. The four
model hashes and 14 existing pixel/pipeline method bodies were verified
unchanged. Input resolution, tile coverage, crop/padding and conversion math
are retained.

Colorfix input/output scratch arrays now live for one entire model session,
instead of being allocated for each of six rows. With the default one worker,
cumulative allocation drops from 63,922,176 to 10,653,696 bytes per photo.
The 53,268,480-byte saving is allocation traffic, not a measured reduction of
peak PSS or a guaranteed latency reduction. Exceptional row cleanup joins an
already-started secondary worker before closing the shared session.

`COLORFIX_PROFILE` reports aggregate fill, model run, output write, preparation
and wall time. Concurrent stage sums can exceed wall time if the explicit
experimental two-worker option is used. Default model processing stays serial.

The separate FastMadrid sRGB shader pool uses at most two workers on CAS.
`madrid_serial.flag` selects the previous one-worker schedule for comparisons.
The pixel shader is unchanged. Opaque Display P3 retains its native direct
path and may receive no benefit from the pool change.

## Measured evidence and current limits

- The user confirmed M3 and M9 output, and M10R output with long processing time.
- An M10R capture with the experimental `ort_par2.flag` present reported
  style 8,855 ms, colorfix 283,936 ms, total model processing 294,610 ms,
  `mask=selfie`, `ep=xnn`, `thr=2`, `par=2`, and `ORIGINAL_CORE_OK`.
  This phone has about 8 GB physical RAM. The temporary flag was removed;
  its result does not establish that parallel inference is faster.
- Earlier same-session single-worker stage intervals ranged around 74–95 s.
  These are pipeline stage intervals, not a controlled build13 benchmark.
- build13 APK assembly, unchanged-entry/class inventory checks, four model
  hashes, v3 signing and zip alignment passed; 17 DEX files contain 34,703
  classes with no duplicate definitions.
- build13 full-view ultra-wide capture, per-stage performance and output
  comparison still need device validation. Do not infer runtime success or
  a speedup from the static checks above.

Historical artifact/source hashes: [build13 provenance](build13-provenance.json).
Signed APK bytes depend on the local signing key. No APK or device images/logs
are included in this source publication.
