# Front Door Key & Garage Remote Holder

A zero-glue, support-free, two-color **Front Door Key & Garage Remote Holder** (`204 × 132 × 31.4 mm` / `8.03" × 5.20" × 1.24"`), designed specifically for the **Bambu Lab P2S** (`256 × 256 mm` build plate) and sized to fit comfortably within a **`10 3/4"` (`273 mm`)** max wall width.

- **4 Ultra-Strong Key Hooks:** Printed flat on their sides so continuous perimeter loops wrap around the entire J-curve and rear mortise tongue — eliminating layer-shear weakness, with an integrated **front slot-cover shield** that hides the insertion track.
- **2 Craftsman Garage Remote Pockets:** Sized for `79.2 × 46.8 × 16.2 mm` remotes (visor clips removed) with an effortless slip fit (`+2.0 mm` width / `+1.6 mm` depth clearance), and **Dave** (left) and **Sara** (right) two-color 45° dovetail nameplate badges that click-lock into twin side snap-detents behind a solid `2.0 mm` inner wall.
- **100% Hidden 2-Screw Wall Mount:** A heavy-duty stepped-lip tapered T-dovetail `wall_cleat` (`5.4 mm` thick with `2.0 mm` retaining lips and `3.4 mm` flared locking flanges) mounts to the wall with 2× countersunk screws (`84 mm` spacing) and locks invisibly into the rear of the holder.
- **Minimal Filament & Waste:** ~100–110 g total filament, zero supports (45° chamfers), and only **1 single Z-layer filament swap** across the entire project.

---

## 1. Exporting STLs from OpenSCAD

1. Open `door_key_remote_holder.scad` in OpenSCAD.
2. Enable the Customizer panel (**Window → Customizer**).
3. Select a `part` from the dropdown, press **F6 (Render)**, then **File → Export → Export as STL**.

### Exact 4-File Export Checklist (For AMS / Bambu Studio)
Export these **4 STLs** from the `part` dropdown:

| # | `part` Value | Output File | Goes On | Filament |
| :---: | :--- | :--- | :--- | :--- |
| **1** | `body` | `body.stl` | **Plate 1** | Main Body Color (e.g. Dark Gray / Charcoal PLA) |
| **2** | `plate_hardware` | `plate_hardware.stl` | **Plate 2** | Main Body Color (4× `hook` + `wall_cleat`) |
| **3** | `badges_base` | `badges_base.stl` | **Plate 3** | Main Body Color *(import together with #4)* |
| **4** | `badges_text` | `badges_text.stl` | **Plate 3** | Contrasting Accent Color (e.g. Matte White PLA) *(import together with #3)* |

**Which parts in the dropdown to skip:**
- **Skip `assembled` & `exploded`:** Preview-only views.
- **Skip `hook`, `hooks_x4`, & `wall_cleat`:** Already combined on `plate_hardware` (only export individually if you need to re-print a single piece).
- **Skip `badges`:** Combined single-STL version (only needed if you are printing **without an AMS** and using a manual layer pause instead of the multi-body STLs #3–#4).

### Useful Customizer Parameters
- `left_label` / `right_label` / `label_font`: Customize the raised badge text (defaults: `"Dave"` / `"Sara"`).
- `hook_tol` / `hook_detent_proj`: Adjust hook mortise fit and rear snap-retention bump (defaults: `0.25` / `0.30` mm).
- `badge_tol` / `badge_detent_proj`: Clearance and side snap-lock detent depth for the nameplate badges in the pocket dovetail (defaults: `0.20` / `0.35` mm).
- `cleat_tol`: Clearance for the hidden rear tapered dovetail wall cleat (default: `0.30` mm).
- `remote_tol_w` / `remote_tol_d`: Clearance per side around the garage remotes (defaults: `1.0` / `0.8` mm).

---

## 2. Bambu Studio Print Settings (Bambu Lab P2S — 0.4 mm Nozzle)

### Shared Baseline Settings (All Plates)
- **Process Profile:** `0.20mm Standard @BBL P2S` (`0.20 mm` first layer + `0.20 mm` layer height)
- **Supports:** **Disabled** (all overhangs are ≤ 45°)
- **Wall Generator:** **Arachne**
- **Sparse Infill:** `15%` **Gyroid**
- **Build Plate:** Textured PEI or Smooth PEI

---

### Plate 1 — Main Holder (`body`) — 0 Swaps
Printed upright (`Y=0` wall-facing back, `Z=0` bottom on build plate).

| Setting | Value | Why |
| :--- | :--- | :--- |
| **Wall loops** | `3` | Rigid backplate and crisp remote pocket walls without wasting filament |
| **Seam position** | `Back` | Keeps the front pockets and chamfered edges clean |
| **Brim** | `None` (or `5 mm` Outer) | Optional `5 mm` outer brim if your build plate needs extra stability for the `132 mm` tall upright print |
| **Supports** | `Disabled` | All pocket undersides, hook tracks, and rear dovetail roofs are 45° self-supporting |

---

### Plate 2 — Hardware (`plate_hardware`: 4× `hook` + `wall_cleat`) — 0 Swaps
Printed flat so the layer lines run along the load-bearing direction of every hook.

| Setting | Value | Why |
| :--- | :--- | :--- |
| **Wall loops** | `5`–`6` | Makes the `9.0 mm` wide hooks and `5.4 mm` wall cleat nearly solid along the load grain for maximum strength |
| **Sparse infill** | `25%` **Gyroid** | Reinforces the core of the hooks and cleat |
| **Elephant foot compensation** | `0.15 mm` | Keeps the hook mortise tongue and dovetail cleat edges dimensionally accurate |
| **Supports** | `Disabled` | All features print flat on the bed |

---

### Plate 3 — Nameplate Badges (`badges_base` + `badges_text` OR `badges`) — 1 Single Swap

#### Option A: Multi-Body Import (Recommended)
1. Export `badges_base.stl` and `badges_text.stl`.
2. Drag **both** files into Bambu Studio at the same time and click **Yes** when asked to load them as a single multi-part object.
3. Assign your **Main Body Color** to `badges_base` and your **Contrasting Accent Color** to `badges_text`.

#### Option B: Single STL Manual Layer Swap
1. Export `badges.stl` and slice at `0.20 mm` layer height (`0.20 mm` first layer).
2. In **Preview**, drag the vertical layer slider to **Layer 11 (`Z = 2.20 mm`)** — verify that Layer 10 finishes the `2.00 mm` base pad and Layer 11 is the first layer of the raised `"Dave"` / `"Sara"` text.
3. Right-click the `+` icon on the slider → **Change Filament** (AMS) or **Add Pause** (manual swap) to your **Contrasting Accent Color**.

#### Badges Custom Settings
| Setting | Value | Why |
| :--- | :--- | :--- |
| **Layer height** | `0.20 mm` | 10 layers base (`2.00 mm`) + 5 layers raised text (`1.00 mm`) |
| **Wall generator** | `Arachne` | Critical for crisp, sharp `"Dave"` and `"Sara"` lettering |
| **Only one wall on top surfaces** | `Enabled` | Cleaner, sharper small text |
| **Top surface pattern** | `Monotonic line` | Uniform surface finish across the badge pad and letters |
| **Ironing (optional)** | `Top surfaces` | Gives the raised letters a smooth, injection-molded look |
| **Flushing volume (Dark → Light)** | `400–450 mm³` | Keeps the light accent text bright and opaque from the very first layer |
| **Prime tower** | `Optional` | Can be made small or disabled for a single swap if flushing volume is `400+ mm³` |
| **Supports** | `Disabled` | Printed flat face-up |

---

## 3. Wall Installation & No-Glue Assembly

1. **Mount the Wall Cleat:** Place `wall_cleat` flat against the wall with the debossed **`UP`** mark upright and level. Mark the 2 screw locations (`84 mm` apart), install drywall anchors if not hitting a stud, and fasten with 2× flat-head countersunk screws. Ensure screw heads sit **sub-flush** inside the countersinks.
2. **Install the 4 Key Hooks:** Push each `hook` straight down into its mortise slot on the front of `body` until the rear detent clicks into place.
3. **Slide in the Nameplates:** Slide the `"Dave"` badge into the left pocket's front U-slot and `"Sara"` into the right pocket's front U-slot until seated at the bottom.
4. **Hang the Holder:** Hold `body` flush against the wall ~`25 mm` above the mounted `wall_cleat`, then slide it straight down until it locks snugly onto the tapered dovetail.

---

## 4. Hardware & Wall Clearance Notes
- **Recommended Screws:** 2× **`#8 × 1-1/4"`** (or **`M4 × 30 mm`**) flat-head countersunk wood/drywall screws + matching drywall anchors.
- **Overall Footprint:** `204 mm` wide × `132 mm` tall × `31.4 mm` deep (`8.03" × 5.20" × 1.24"`), leaving plenty of margin inside a `10 3/4"` (`273 mm`) wall section.

---

## 5. Fitment & Tolerance Tuning
If you want to adjust the feel after test-printing, tweak these Customizer values in `door_key_remote_holder.scad`:

| Symptom | Parameter to Adjust | Direction |
| :--- | :--- | :--- |
| Key hooks too tight in mortise slot | `hook_tol` (default `0.25`) | Increase to `0.30`–`0.35` |
| Key hooks lift out too easily | `hook_detent_proj` (default `0.30`) | Increase to `0.40` |
| Nameplate badges too tight in dovetail | `badge_tol` (default `0.20`) | Increase to `0.25`–`0.30` |
| Nameplate badges slide out too easily | `badge_detent_proj` (default `0.35`) | Increase to `0.40`–`0.45` |
| Holder too tight on rear wall cleat | `cleat_tol` (default `0.30`) | Increase to `0.35`–`0.40` |
| Garage remotes too tight / loose | `remote_tol_w` / `remote_tol_d` (`1.0` / `0.8`) | Adjust by `±0.20` mm |
