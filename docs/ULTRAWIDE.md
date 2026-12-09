# Mi 10 Ultra ultrawide controls

Build14 adds the missing 0.5× shortcut and retains 0.6×. On the connected cas device, the complete HAL inventory contains four independent rear optical signatures (main ID0, short tele ID2, ultrawide ID3, periscope ID4). No second independent ultrawide signature was found among the twelve exposed HAL endpoints. The stock camera UI observed during this check shows 0.5, 0.8, 1, 2 and 5.

The port now offers 0.5, 0.6, 1, 2 and 5. ID3 uses global base 0.5; local zoom is global / 0.5, so 0.5 selects the full sensor and 0.6 selects local 1.2. These are two zoom shortcuts on the verified ultrawide sensor. The physical camera routing, lens initialization and CAS zoom lower bound use the same base. Non-CAS ranges retain the donor behavior.

A CAS-only preflight rejects busy physical-lens changes before the parent persists the new ratio, allowing a later retry. The existing final switch guards remain.

The full build verifies unchanged APK entries, DEX/class inventories, original class bodies, model and native hashes, alignment, signing identity and immutable source inputs. On-device validation confirmed 0.5 → ID3 → local 1.0 → full Rect(0,0–5184,3880), and 0.6 → ID3 → local 1.2 → Rect(432,324–4752,3556). Both shots saved and decoded at 4032×3024 with 1.95 mm focal length and their respective zoom values in EXIF. The second shot logged ORT_OK, CPU_MODEL_OK and ORIGINAL_CORE_OK. Switching 1× → ID0, 2× → ID2, 5× → ID4 and back to 0.5× → ID3 also passed. The processing notification appeared and was removed after completion. Model processing remains slow on this device; no speedup is claimed.
