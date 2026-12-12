# Build18: CAS haptic compatibility and zoom focus handling

Build18 adds a CAS-only public Android haptic path for existing camera and
palette controls. It also includes the build17 zoom focus prefix. It keeps
the current 5x lens behavior; the user ended further work on 5x blur.

## Haptic routing

`CasHaptics` lives alongside the existing compatibility helpers in `cas-cpu`
and is packaged as the sixth class in that DEX. The existing
`org.haotian.palette.Haptics.click(View)` delegates to it on CAS. Other devices
retain the original helper path and native camera routing.

CAS native camera events pass through the existing `Br/e` (`VibratorContext`)
entry point. Its readiness check permits the CAS helper, and its dispatch
method handles the known camera event enum before returning. This avoids a
missing MIUI linear-motor strategy silently swallowing those events and avoids
running a second native effect for an event already handled by the helper.

| Control/event | Android predefined effect |
| --- | --- |
| Palette buttons and existing shutter View hook | View `CLOCK_TICK`, with predefined `EFFECT_TICK` fallback |
| Discrete mode, camera, filter or panel switches | `EFFECT_CLICK` |
| Zoom selection, bokeh/scale adjustment and burst ticks | `EFFECT_TICK` |
| Native `SNAPCLICK` / `DELAYSNAPCLICK` dispatch | Skipped here; the existing shutter View hook owns feedback |
| Native `EVCHANGE` | Remains a no-op, matching the original strategy |

The helper uses public `Vibrator` predefined effects with sonification
`AudioAttributes`. It shares a 60 ms debounce across its callers. It honors the
system `haptic_feedback_enabled` setting and the originating View's haptic
setting where a View is supplied. It checks device vibrator availability, so
controls continue to work if an effect cannot be played. Effect strength and
physical feel depend on the phone's vibrator driver and system settings;
host checks cannot establish what the user feels.

The original palette code intentionally disables its donor vibration strategy
on the Legendary parameter slider. This update does not establish continuous
feedback on every slider movement. It preserves the existing interaction
triggers instead of synthesizing feedback from all touch events.

## Zoom focus prefix carried from build17

The CAS `LT3/a.J7(IFF)Z` zoom path now performs the relevant parent focus
handling after its existing live/busy/unavailable gates and before comparing
physical camera IDs:

- Accepted actions 0, 24, 23, 6, 18, 16, 17 and 4 unlock AE/AF if it is locked.
- Toggle actions 0 and 24 restore continuous center focus when the focus
  manager exists and its existing state guards permit a reset.
- The handling also runs for accepted changes within the same physical lens,
  where no camera reopen would otherwise reset autofocus.

This restores omitted zoom-event behavior. It is not a new timeout that resets
successful stationary touch focus, and it does not change manual focus or
5x lens calibration.

## 5x scope and historical observations

Build17 was installed during the December 12-13 investigation. The lens showed
focus motor scanning and reported focus success while the preview could still
look blurred. Forcing the same TELE 5X lens in the stock camera's professional
mode also produced a blurred view in that scene. Moving manual focus changed
sharpness. These observations do not establish that this adaptation caused
that blur or identify its root cause.

The user decided to stop modifying 5x. Build18 retains its lens routing and
focus calibration. It makes no claim to repair 5x image detail.

## Upstream reference and license

The reference is upstream [Haptics.java at commit
88bb3d1](https://github.com/Arimacose/Leica-Instant-for-haotian/blob/88bb3d1ee87ff32d42d086b3101f827761f4d6fd/src/main/java/org/haotian/palette/Haptics.java).
That helper checks the system/View switches, debounces at 60 ms, tries MIUI
`MIUI_MESH_NORMAL` through `HapticCompat`, and falls back to Android
`CLOCK_TICK`. Its published source was introduced by [commit
2b0f436](https://github.com/Arimacose/Leica-Instant-for-haotian/commit/2b0f436d6799d8d894dcbcb252bfeea41986a40e).

The CAS path follows that guarded compatibility approach using public Android
effects. The upstream original adaptation helper is covered by its scoped
[MIT License](https://github.com/Arimacose/Leica-Instant-for-haotian/blob/88bb3d1ee87ff32d42d086b3101f827761f4d6fd/LICENSE);
the copyright notice is retained in `Leica-Instant-for-haotian/LICENSE`.
See [LICENSING.md](../LICENSING.md) for the boundary around third-party camera
classes, resources, algorithms and composite APKs.

## Build and validation status

```powershell
pwsh -NoProfile -File tools/Build-Camera.ps1 -MonopanBridge -OutputName 'Leica-R1-e-cas-experimental-18-haptics.apk'
```

Build18 completed with the exact pinned base, CPU model set, native bridge,
and source inventory. The signed APK is
`dist/Leica-R1-e-cas-experimental-18-haptics.apk`; its SHA-256 and complete
source manifest are recorded in [build18 provenance](build18-provenance.json).
The build replaced eight APK entries and added six DEX/model entries, verified
6,699 unchanged entries, 71 native libraries, and 1,325 assets. The final
inventory contains 34,705 classes across 17 DEX files with no duplicates. APK
v3 signature, zip alignment, and the existing development signing certificate
were verified.

Forty host cases passed against the production haptic helper, and Java 8
compilation against Android 35 passed. These checks cover system and View
settings, debounce behavior, all native action mappings, duplicate shutter
suppression, and exception handling. The host harness does not emulate the
phone's vibrator.

Build18 installed successfully over the existing camera on the Mi 10 Ultra;
the package remains R1-e and the signing identity matches. After installation,
the user tested it on the phone and confirmed that it vibrates. Haptic feedback
was enabled in system settings. The device disconnected before an app-tagged
vibrator history snapshot was captured, so the feedback confirmation is the
user's physical test rather than an independently saved service trace.

The existing builder checks the pinned base APK and models, exact DEX changes,
unchanged class bodies, duplicate definitions, APK entries, native libraries,
source hashes, signing and alignment. Those checks must pass for the new
helper inventory as well as the replacement classes. They do not demonstrate
physical vibration or camera behavior.

The earlier build17 instrumentation attempts failed at startup with
`Camera did not become ready`. They are not passing 5x-to-6x regression tests.
A successful reopen of physical ID4 and a later continuous AF state likewise
do not prove that a same-lens zoom event restored focus.

Additional checks still include haptics disabled, individual palette and zoom
controls, shutter duplicate suppression, and same-lens touch focus followed by
a zoom toggle. A controlled same-lens focus regression and changes in target
distance are needed before claiming the focus reset is verified. Historical
build14 ultrawide capture results and build16 host checks retain their original
scope.
