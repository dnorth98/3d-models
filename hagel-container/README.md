# Hagelslag 600g Two-Color Container

A zero-glue, support-free, two-color **600g Hagelslag container** (~1.24 L usable inner volume for 2× 300g bags + ~24% headroom), designed specifically for the **Bambu Lab P2S** (256 × 256 mm build plate).

- **Food-Safe Contact:** Only **Baby Blue PLA Pure** (`tub`, `lid` underside/plug, `spoon`) touches the hagelslag.
- **Minimal Filament Waste:** Only **2 total Z-layer filament swaps** across the entire project (~1.5–2 g total purge).
- **Zero Fragile Clips, Zero Glue & Zero Supports:** 1-piece fused lid (no snap-hooks to break in PLA), gentle rear shell detents, captive faceplate locked by the tub's upper lip, 45° chamfers, and 45° gussets.
- **Easy Cleaning:** The blue inner tub unclips cleanly for hand-washing.

---

## 1. Exporting STLs from OpenSCAD

1. Open `hagelslag_container.scad` in OpenSCAD.
2. Enable the Customizer panel (**Window → Customizer**).
3. Select a `part` from the dropdown, press **F6 (Render)**, then **File → Export → Export as STL**.

### Exact 6-File Export Checklist (For AMS / Bambu Studio)
Export these **6 STLs** from the `part` dropdown:

| # | `part` Value | Output File | Goes On | Filament |
| :---: | :--- | :--- | :--- | :--- |
| **1** | `plate_blue` | `plate_blue.stl` | **Plate 1** | Baby Blue PLA Pure (includes `tub` + `spoon`) |
| **2** | `shell` | `shell.stl` | **Plate 2** | Bambu Matte White PLA |
| **3** | `faceplate_blue` | `faceplate_blue.stl` | **Plate 3** | Baby Blue PLA Pure *(import together with #4)* |
| **4** | `faceplate_white` | `faceplate_white.stl` | **Plate 3** | Bambu Matte White PLA *(import together with #3)* |
| **5** | `lid_white` | `lid_white.stl` | **Plate 4** | Bambu Matte White PLA *(import together with #6)* |
| **6** | `lid_blue` | `lid_blue.stl` | **Plate 4** | Baby Blue PLA Pure *(import together with #5)* |

**Which parts in the dropdown to skip:**
- **Skip `assembled` & `exploded`:** Preview-only views.
- **Skip `tub` & `spoon`:** Already combined in `plate_blue` (only export individually if you need to re-print just one).
- **Skip `faceplate` & `lid`:** Combined single-STL versions (only needed if you are printing **without an AMS** and using manual layer pauses instead of the multi-body STLs #3–#6).

### Useful Customizer Parameters
- `logo_text` / `weight_text` / `logo_font`: Customize the raised front text.
- `fit_tol`: Clearance between the blue `tub` and white `shell` (default `0.30` mm).
- `tub_detent_proj`: Rear tub-retention detent bump depth (default `0.55` mm; gentle for Matte PLA).
- `lid_tol` / `lid_nub_interference`: Adjusts lid plug snugness (default `0.25` / `0.08` mm).
- `lid_explode`: Vertical lid offset in `assembled` preview (`0` = closed, `18` = floating).

---

## 2. Bambu Studio Print Settings (Bambu Lab P2S — 0.4 mm Nozzle)

### Shared Baseline Settings (All Plates)
- **Process Profile:** `0.20mm Standard @BBL P2S` (`0.20 mm` first layer + `0.20 mm` layer height)
- **Supports:** **Disabled** (all overhangs are ≤ 45°)
- **Wall Generator:** **Arachne**
- **Sparse Infill:** `15%` **Gyroid**
- **Build Plate:** Textured PEI or Smooth PEI

> **Tip:** Keep **Plate 3** and **Plate 4** on separate build plates so each plate performs only **1 single Z-layer filament swap**.

---

### Plate 1 — Baby Blue PLA Pure (`plate_blue`: `tub` + `spoon`) — 0 Swaps
Contains `tub` (upright) and `spoon` (flat on back).

| Setting | Value | Why |
| :--- | :--- | :--- |
| **Wall loops** | `4`–`5` | Makes the `2.6 mm` tub wall solid with no internal infill voids for food-contact cleanliness and rigidity |
| **Top / Bottom shell layers** | `5` / `5` | Ensures a completely solid, sealed floor on `tub` |
| **Seam position** | `Back` | Keeps the visible blue rim and spoon clean |
| **Brim** | `None` | Optional `5 mm` outer brim on `spoon` only if needed for bed adhesion |
| **Supports** | `Disabled` | All features are self-supporting |

---

### Plate 2 — Bambu Matte White PLA (`shell`) — 0 Swaps
Contains the outer `shell` (upright).

| Setting | Value | Why |
| :--- | :--- | :--- |
| **Wall loops** | `4` | Keeps the rear `shell` detent tabs solid and durable |
| **Wall generator** | `Arachne` | Cleanly slices thin tab slots and front U-slot edges |
| **Seam position** | `Back` | Keeps the front matte white pillars clean |
| **Bridge speed** | `25–30 mm/s` | Ensures a crisp, sag-free `12.6 mm` straight bridge on the side spoon sleeve |
| **Elephant foot compensation** | `0.15 mm` | Keeps the front U-slot dimensions accurate |
| **Supports** | `Disabled` | All features are self-supporting |

---

### Plate 3 — Front Faceplate (`faceplate_blue` + `faceplate_white` OR `faceplate`) — 1 Single Swap

#### Option A: Multi-Body Import (Recommended)
1. Export `faceplate_blue.stl` and `faceplate_white.stl`.
2. Drag **both** files into Bambu Studio at the same time and click **Yes** when asked to load them as a single multi-part object.
3. Assign **Baby Blue PLA Pure** to `faceplate_blue` and **Matte White PLA** to `faceplate_white`.

#### Option B: Single STL Manual Layer Swap
1. Export `faceplate.stl` and slice at `0.20 mm` layer height (`0.20 mm` first layer).
2. In **Preview**, drag the vertical layer slider to **Layer 14 (`Z = 2.80 mm`)** — verify that Layer 13 is the top of the blue pad (`Z = 2.60 mm`) and Layer 14 is the first layer of the raised toast/text.
3. Right-click the `+` icon on the slider → **Change Filament** (AMS) or **Add Pause** (manual swap) to **Matte White PLA**.

#### Faceplate Custom Settings
| Setting | Value | Why |
| :--- | :--- | :--- |
| **Layer height** | `0.20 mm` | 13 layers blue (`2.60 mm`) + 7 layers white (`1.40 mm` raised relief) |
| **Wall generator** | `Arachne` | Critical for crisp `1.5 mm` sprinkles and `HAGELSLAG` / `600g` letters |
| **Only one wall on top surfaces** | `Enabled` | Cleaner, sharper small text |
| **Top surface pattern** | `Monotonic line` | Uniform surface finish across the logo and pad |
| **Ironing (optional)** | `Top surfaces` | Gives the raised white logo a smooth, injection-molded look |
| **Flushing volume (Blue → White)** | `400–450 mm³` | Keeps the white text bright and opaque from the very first white layer |
| **Prime tower** | `Optional` | Can be made small or disabled for a single swap if flushing volume is `400+ mm³` |
| **Supports** | `Disabled` | Printed flat face-up |

---

### Plate 4 — 1-Piece Lid (`lid_white` + `lid_blue` OR `lid`) — 1 Single Swap

Printed **upside-down** so the top cap gets a smooth build-plate finish and the entire food-facing underside is solid Baby Blue PLA Pure.

#### Option A: Multi-Body Import (Recommended)
1. Export `lid_white.stl` and `lid_blue.stl`.
2. Drag **both** files into Bambu Studio at the same time and click **Yes** when asked to load them as a single multi-part object.
3. Assign **Matte White PLA** to `lid_white` and **Baby Blue PLA Pure** to `lid_blue`.

#### Option B: Single STL Manual Layer Swap
1. Export `lid.stl` and slice at `0.20 mm` layer height (`0.20 mm` first layer).
2. In **Preview**, drag the vertical layer slider to **Layer 19 (`Z = 3.80 mm`)** — verify that Layer 18 is the top of the white cap (`Z = 3.60 mm`) and Layer 19 is the first layer of the blue collar.
3. Right-click the `+` icon on the slider → **Change Filament** (AMS) or **Add Pause** (manual swap) to **Baby Blue PLA Pure**.

#### Lid Custom Settings
| Setting | Value | Why |
| :--- | :--- | :--- |
| **Layer height** | `0.20 mm` | 18 layers white (`3.60 mm`) + 52 layers blue (`10.40 mm`) |
| **Wall loops** | `4` | Keeps the plug skirt and friction nubs rigid |
| **Wall generator** | `Arachne` | Cleanly slices the top V-groove and plug walls |
| **Elephant foot compensation** | `0.15 mm` | Keeps the top perimeter V-groove crisp |
| **Flushing volume (White → Blue)** | `250–300 mm³` | Clean transition from Matte White to Baby Blue |
| **Supports** | `Disabled` | Steps strictly inward as Z increases |

---

## 3. No-Glue Assembly & Disassembly

### Assembly
1. **Faceplate:** Slide the `faceplate` straight down into the front U-slot of the white `shell`.
2. **Inner Tub:** Push the blue `tub` down into the `shell` until the two rear detent tabs click gently into the tub's back pockets. The tub's front upper lip locks the faceplate in place.
3. **Spoon & Lid:** Drop the `spoon` into the right-hand side sleeve and press the 1-piece `lid` onto the tub.

### Disassembly for Washing
- Press the two rear recessed tabs on the `shell` gently outward and slide the blue `tub` straight up.

---

## 4. Food-Safety & Care
- **Hand-wash only:** Wash the Baby Blue food-contact parts (`tub`, `lid`, `spoon`) in cool or lukewarm soapy water. **Do not put PLA in a dishwasher** (it warps above ~55 °C).
- **Nozzle:** Use a clean nozzle (stainless steel or hardened steel recommended) and wash parts before first food use.

---

## 5. Fitment & Tolerance Tuning
If you want to adjust the feel after test-printing, tweak these Customizer values in `hagelslag_container.scad`:

| Symptom | Parameter to Adjust | Direction |
| :--- | :--- | :--- |
| Lid too tight / hard to lift | `lid_nub_interference` (default `0.08`) | Decrease to `0.04` or `0.00` |
| Lid too loose | `lid_nub_interference` (default `0.08`) | Increase to `0.12` |
| Blue tub too tight in white shell | `fit_tol` (default `0.30`) | Increase to `0.35`–`0.40` |
| Rear shell tabs too stiff | `tub_detent_proj` (default `0.55`) | Decrease to `0.35` or `0.00` |
| Faceplate too tight in U-slot | `plate_tol` (default `0.30`) | Increase to `0.35`–`0.40` |
