// ============================================================================
// Hagelslag 600g (2x 300g) Two-Color Container
// Designed for Bambu Lab P2S (256 x 256 mm)
//   - Zero glue (snap-fit & captive slide-in assembly)
//   - Zero supports (45 deg chamfers & support-free bridges)
//   - 100% food-safe Baby Blue PLA contact (seamless inner tub + sealed lid plug)
//   - Minimal filament waste (only 1 single Z-layer swap on the front faceplate)
// ============================================================================

/* [Part Selection] */
// Select which view or printable part to render
part = "assembled"; // [assembled, exploded, shell, tub, faceplate, faceplate_blue, faceplate_white, lid, lid_white, lid_blue, spoon, plate_blue]

/* [Container Capacity & Dimensions] */
// Inner tub cavity width (mm)
inner_w = 114.0;
// Inner tub cavity depth (mm)
inner_d = 94.0;
// Inner tub corner radius (mm)
inner_r = 12.0;
// Inner tub total height (mm) - ~1.24 L usable volume for 2x300g + ~24% headroom
tub_h = 128.0;
// Tub wall & floor thickness (mm)
tub_wall = 2.6;
tub_floor = 2.6;

/* [Tolerances] */
// Clearance between blue tub and white outer shell (mm)
fit_tol = 0.30;
// Clearance between lid plug and tub mouth (mm)
lid_tol = 0.25;
// Interference per friction nub on lid plug (mm)
lid_nub_interference = 0.08;
// Clearance for faceplate sliding in shell slot (mm)
plate_tol = 0.30;
// Rear tub-retention detent bump depth (mm) - gentle for Matte PLA (0 = friction only)
tub_detent_proj = 0.55;

/* [Logo & Text] */
// Main front text
logo_text = "HAGELSLAG";
// Weight subtext
weight_text = "600g";
// Font for raised text
logo_font = "Liberation Sans:style=Bold";
// Curve resolution
curve_fn = 64;

/* [Preview] */
// Lid vertical offset in 'assembled' view (mm) - set to 0 for closed
lid_explode = 18.0;

/* [Hidden] */
$fn = curve_fn;
eps = 0.05;

// Colors
col_white = "#F4F4F0";
col_blue  = "#88BEE6";

// Derived Tub Dimensions
tub_w = inner_w + 2 * tub_wall;       // 119.2
tub_d = inner_d + 2 * tub_wall;       // 99.2
tub_r = inner_r + tub_wall;           // 14.6

// Derived Shell Dimensions
shell_floor  = 3.2;
shell_x_wall = 3.2;
shell_y_wall = 3.9;
shell_h      = 126.5;

cav_w = tub_w + 2 * fit_tol;          // 119.8
cav_d = tub_d + 2 * fit_tol;          // 99.8
cav_r = tub_r + fit_tol;              // 14.9

shell_w = cav_w + 2 * shell_x_wall;   // 126.2
shell_d = cav_d + 2 * shell_y_wall;   // 107.6
shell_r = 18.0;

tub_z0  = shell_floor;                // 3.2
tub_top = tub_z0 + tub_h;             // 131.2

// Front U-window & Faceplate Slot
win_w     = 78.0;
win_z0    = 13.0;
win_r     = 10.0;
slot_w    = 86.2;
slot_z0   = 9.0;
slot_r    = 14.0;
slot_lip  = 1.9;  // front outer lip thickness (Y = -51.9 to -53.8)
slot_deep = 2.1;  // slot depth behind lip (Y = -49.8 to -51.9)

// Faceplate Dimensions (flat print coordinates: Z=0 at back)
plate_flange_w = slot_w - 2 * plate_tol;        // 85.6
plate_flange_h = (shell_h - 0.3) - (slot_z0 + 0.1); // 117.1 (Z_world 9.1..126.2)
plate_flange_r = slot_r - 0.2;                  // 13.8
plate_flange_t = 1.7;

plate_pad_w    = win_w - 2 * plate_tol;         // 77.4
plate_pad_h    = (shell_h - 0.3) - (win_z0 + 0.3);  // 112.9 (Z_world 13.3..126.2)
plate_pad_r    = win_r - plate_tol;             // 9.7
plate_pad_t    = 0.9;                           // total blue = 2.6 mm
plate_relief_t = 1.4;                           // white raised logo = 2.6..4.0 mm

// Lid Dimensions (1-piece upside-down print: White Z=0..3.6, Blue Z=3.6..14.0)
lid_white_t   = 3.6;
lid_collar_t  = 2.4;                            // solid food-safe blue deck & collar
plug_w        = inner_w - 2 * lid_tol;          // 113.5
plug_d        = inner_d - 2 * lid_tol;          // 93.5
plug_r        = inner_r - lid_tol;              // 11.75
plug_h        = 8.0;                            // Z = 6.0..14.0
plug_wall     = 2.4;
plug_collar_w = tub_w + 0.3;                    // 119.5
plug_collar_d = tub_d + 0.3;                    // 99.5
plug_collar_r = tub_r + 0.15;                   // 14.75

lid_tab_w     = 32.0;
lid_tab_ext   = 5.5;

// ============================================================================
// Helper Primitives
// ============================================================================

module rrect_2d(w, d, r) {
    rr = min(r, w/2 - 0.01, d/2 - 0.01);
    offset(r = rr)
        square([max(0.02, w - 2*rr), max(0.02, d - 2*rr)], center = true);
}

// U-shaped 2D profile (rounded bottom corners, flat open top)
module u_profile_2d(w, h, r) {
    union() {
        translate([0, -h/2 + r])
            offset(r = r)
                square([w - 2*r, 0.01], center = true);
        translate([0, r/2])
            square([w, h - r], center = true);
    }
}

// Rounded rectangle prism with optional 45-deg bottom & top chamfers
module chamfered_rrect(w, d, h, r, cb = 0, ct = 0) {
    if (cb == 0 && ct == 0) {
        linear_extrude(height = h)
            rrect_2d(w, d, r);
    } else {
        hull() {
            if (cb > 0) {
                linear_extrude(height = 0.01)
                    rrect_2d(w - 2*cb, d - 2*cb, max(0.5, r - cb));
                translate([0, 0, cb])
                    linear_extrude(height = 0.01)
                        rrect_2d(w, d, r);
            } else {
                linear_extrude(height = 0.01)
                    rrect_2d(w, d, r);
            }
            if (ct > 0) {
                translate([0, 0, h - ct - 0.01])
                    linear_extrude(height = 0.01)
                        rrect_2d(w, d, r);
                translate([0, 0, h - 0.01])
                    linear_extrude(height = 0.01)
                        rrect_2d(w - 2*ct, d - 2*ct, max(0.5, r - ct));
            } else {
                translate([0, 0, h - 0.01])
                    linear_extrude(height = 0.01)
                        rrect_2d(w, d, r);
            }
        }
    }
}

module capsule_2d(len, wid) {
    hull() {
        translate([-(len - wid)/2, 0]) circle(d = wid);
        translate([ (len - wid)/2, 0]) circle(d = wid);
    }
}

// ============================================================================
// 1. White Outer Shell (prints upright at Z = 0)
// ============================================================================

module shell_part() {
    y_back_inner = cav_d / 2;                   // 49.9
    y_back_outer = shell_d / 2;                 // 53.8

    difference() {
        union() {
            // Main outer body with 2.4 mm 45-deg bottom chamfer
            chamfered_rrect(shell_w, shell_d, shell_h, shell_r, cb = 2.4, ct = 0);

            // Integrated +X spoon sleeve (Z = 48..74, gussets Z = 40..48)
            spoon_sleeve();
        }

        // Inner tub cavity
        translate([0, 0, shell_floor])
            linear_extrude(height = shell_h - shell_floor + eps)
                rrect_2d(cav_w, cav_d, cav_r);

        // Front U-window opening through outer lip (Y = -51.9 to -53.8)
        win_h = shell_h - win_z0 + eps;
        translate([0, -shell_d/2 + slot_lip/2 - eps, win_z0 + win_h/2])
            rotate([90, 0, 0])
                linear_extrude(height = slot_lip + 2*eps, center = true)
                    u_profile_2d(win_w, win_h, win_r);

        // Inner U-slot for captive faceplate (Y = -49.8 to -51.9)
        slot_h = shell_h - slot_z0 + eps;
        translate([0, -cav_d/2 - slot_deep/2 + eps, slot_z0 + slot_h/2])
            rotate([90, 0, 0])
                linear_extrude(height = slot_deep + 2*eps, center = true)
                    u_profile_2d(slot_w, slot_h, slot_r);

        // Rear cantilever snap tab slots (X = +/- 26.0, width 16.0, Z = 88.5..126.5, 38 mm long)
        for (sx = [-1, 1]) {
            cx = sx * 26.0;
            // Flanking vertical slots (1.6 mm wide)
            for (side = [-1, 1]) {
                translate([cx + side * (8.0 + 0.8), (y_back_inner + y_back_outer)/2, 88.5 + 19.0])
                    cube([1.6, shell_y_wall + 1.0, 38.0 + eps], center = true);
            }
            // Outer back recess (1.7 mm deep -> tab thickness 2.2 mm for gentle Matte PLA flex)
            translate([cx, y_back_outer - 0.85 + eps, 88.5 + 19.0])
                cube([16.0, 1.7 + 2*eps, 38.0 + eps], center = true);
        }
    }

    // Rear snap tab inward catch bumps (Z = 117.5..121.5)
    if (tub_detent_proj > 0) {
        for (sx = [-1, 1]) {
            translate([sx * 26.0, y_back_inner, 117.5])
                snap_nose(width = 16.0, proj = tub_detent_proj, h = 4.0);
        }
    }

    // Subtle front-side detents on inner +/-X walls (Y = -18.0, Z = 115.0)
    for (sx = [-1, 1]) {
        translate([sx * (cav_w/2), -18.0, 115.0])
            rotate([0, 0, sx > 0 ? -90 : 90])
                snap_nose(width = 12.0, proj = 0.45, h = 2.2);
    }
}

// 45-deg sloped catch nose (points toward -Y in local coords)
module snap_nose(width, proj, h) {
    translate([-width/2, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = width)
                polygon([
                    [0.05, 0],
                    [-proj, proj],
                    [-proj, h - proj],
                    [0.05, h]
                ]);
}

module spoon_sleeve() {
    x0 = shell_w / 2 - 0.05; // 63.05 (overlap into shell wall)
    x_slot_in  = 64.1;
    x_slot_out = 68.5;
    x_outer    = 71.1;
    y_slot     = 6.3;        // slot Y = -6.3..+6.3 (12.6 mm)
    y_arm      = 9.1;        // arm outer Y = +/-9.1 (2.8 mm thick)
    z_bot      = 48.0;
    z_top      = 74.0;
    z_gusset   = 40.0;

    // Back plate & side arms
    translate([x0, -y_arm, z_bot])
        cube([x_slot_in - x0, 2 * y_arm, z_top - z_bot]);

    for (sy = [-1, 1]) {
        // Side arm
        translate([x_slot_in - 0.02, sy > 0 ? y_slot : -y_arm, z_bot])
            cube([x_outer - x_slot_in + 0.02, y_arm - y_slot, z_top - z_bot]);

        // 45-deg triangular support gusset under each arm (Z = 40..48)
        translate([x0, sy > 0 ? y_slot : -y_arm, z_bot])
            rotate([-90, 0, 0])
                linear_extrude(height = y_arm - y_slot)
                    polygon([
                        [0, 0],
                        [x_outer - x0, 0],
                        [0, z_bot - z_gusset]
                    ]);
    }

    // Outer bridge (X = 68.5..71.1, Y = -9.1..+9.1)
    translate([x_slot_out, -y_arm, z_bot])
        cube([x_outer - x_slot_out, 2 * y_arm, z_top - z_bot]);
}

// ============================================================================
// 2. Baby Blue Seamless Inner Tub (prints upright at Z = 0)
// ============================================================================

module tub_part() {
    difference() {
        union() {
            // Main outer body with 2.0 mm bottom chamfer
            chamfered_rrect(tub_w, tub_d, tub_h, tub_r, cb = 2.0, ct = 0);

            // Front upper retainer lip (prevents faceplate from sliding up)
            // World Z = 126.5..131.2 -> Tub Z = 123.3..128.0
            // Width = 77.0 mm (clears 78.0 mm U-window), flares 2.4 mm forward
            translate([-38.5, -tub_d/2 + 0.05, tub_h - 4.7])
                rotate([90, 0, 90])
                    linear_extrude(height = 77.0)
                        polygon([
                            [0.05, 0],
                            [-2.4, 2.4],
                            [-2.4, 4.7],
                            [0.05, 4.7]
                        ]);
        }

        // Seamless food-safe inner cavity with 3.0 mm bottom chamfer & 1.5 mm top lead-in
        translate([0, 0, tub_floor])
            chamfered_rrect(inner_w, inner_d, tub_h - tub_floor + eps, inner_r, cb = 3.0, ct = 0);

        // Top mouth 1.5 mm 45-deg lead-in chamfer for smooth lid seating
        translate([0, 0, tub_h - 1.5])
            hull() {
                linear_extrude(height = 0.01)
                    rrect_2d(inner_w, inner_d, inner_r);
                translate([0, 0, 1.5 + eps])
                    linear_extrude(height = 0.01)
                        rrect_2d(inner_w + 3.0, inner_d + 3.0, inner_r + 1.5);
            }

        // Rear catch pockets (World Z = 117.0..122.0 -> Tub Z = 113.8..118.8)
        if (tub_detent_proj > 0) {
            for (sx = [-1, 1]) {
                translate([sx * 26.0, tub_d/2 + eps, 113.8])
                    pocket_cut(width = 18.0, depth = tub_detent_proj + 0.20 + eps, h = 5.0);
            }
        }

        // Subtle front-side detent pockets (Y = -18.0, World Z = 115.0 -> Tub Z = 111.8)
        for (sx = [-1, 1]) {
            translate([sx * (tub_w/2 + eps), -18.0, 111.5])
                rotate([0, 0, sx > 0 ? -90 : 90])
                    pocket_cut(width = 14.0, depth = 0.55 + eps, h = 2.8);
        }
    }
}

// Pocket cut with 45-deg internal ceiling (zero supports)
module pocket_cut(width, depth, h) {
    translate([-width/2, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = width)
                polygon([
                    [0, 0],
                    [-depth, 0],
                    [-depth, h - depth],
                    [0, h]
                ]);
}

// ============================================================================
// 3. Front Faceplate (prints flat face-up at Z = 0, 1 swap at Z = 2.6 mm)
// ============================================================================

module toast_crust_2d() {
    // Smooth organic bread slice (~44 mm wide x ~48 mm tall)
    difference() {
        offset(r = 3.2)
            toast_core_2d();
        toast_core_2d();
    }
}

module toast_core_2d() {
    // Inner bread crumb area
    union() {
        // Loaf top dome
        translate([0, 10.5])
            hull() {
                translate([-11.0, 0]) circle(r = 7.5);
                translate([ 11.0, 0]) circle(r = 7.5);
                translate([0, 2.5])   circle(r = 7.5);
            }
        // Tapered body
        hull() {
            translate([0, 8.0])
                rrect_2d(32.0, 12.0, 4.0);
            translate([0, -10.5])
                rrect_2d(30.0, 14.0, 5.0);
        }
    }
}

// Non-overlapping sprinkles well inside toast_core_2d()
sprinkles_data = [
    [-9.5,  14.0,  28], [-2.0,  15.5, -18], [ 6.5,  14.5,  42], [11.5,  11.0, -55],
    [-11.0,  8.0, -35], [-4.5,   9.5,  15], [ 3.0,   8.5, -48], [10.0,   5.0,  22],
    [-8.5,   2.5,  55], [-1.5,   3.5, -25], [ 5.5,   2.0,  12], [-11.5, -3.0,  18],
    [-5.0,  -2.5, -62], [ 2.0,  -3.5,  38], [ 9.0,  -2.0, -15], [-9.0,  -8.5, -40],
    [-2.5,  -8.0,  25], [ 4.5,  -9.0, -52], [10.0,  -7.5,  60], [-6.5, -13.5,  10],
    [ 1.0, -13.5, -30], [ 7.5, -13.0,  45]
];

module faceplate_blue_part() {
    union() {
        // Flange base (Z = 0..1.7)
        linear_extrude(height = plate_flange_t)
            u_profile_2d(plate_flange_w, plate_flange_h, plate_flange_r);

        // Stepped visible window pad (Z = 1.7..2.6)
        // Aligned to top of flange: top is at Y = +plate_flange_h/2
        pad_y_offset = (plate_flange_h - plate_pad_h) / 2;
        translate([0, pad_y_offset, plate_flange_t - eps])
            linear_extrude(height = plate_pad_t + eps)
                u_profile_2d(plate_pad_w, plate_pad_h, plate_pad_r);
    }
}

module faceplate_white_part() {
    z0 = plate_flange_t + plate_pad_t; // 2.6 mm
    pad_y_offset = (plate_flange_h - plate_pad_h) / 2;

    translate([0, pad_y_offset, z0 - eps])
        linear_extrude(height = plate_relief_t + eps) {
            // Toast icon centered in upper portion
            translate([0, 14.5]) {
                toast_crust_2d();
                for (s = sprinkles_data) {
                    translate([s[0], s[1]])
                        rotate([0, 0, s[2]])
                            capsule_2d(4.8, 1.5);
                }
            }

            // "HAGELSLAG"
            translate([0, -24.5])
                text(logo_text, size = 8.4, font = logo_font, halign = "center", valign = "center");

            // "600g"
            translate([0, -37.5])
                text(weight_text, size = 6.0, font = logo_font, halign = "center", valign = "center");
        }
}

// ============================================================================
// 4. 1-Piece Upside-Down Food-Safe Lid (Zero Clips, 1 Swap at Z = 3.60 mm)
// ============================================================================

// Matte White Lid Top Cap (Z = 0.0..3.6, prints upside-down, top face at Z = 0)
module lid_white_part() {
    difference() {
        union() {
            // Main deck with 1.2 mm 45-deg bottom chamfer
            chamfered_rrect(shell_w, shell_d, lid_white_t, shell_r, cb = 1.2, ct = 0);

            // Front finger-lift tab (-Y center)
            translate([0, -shell_d/2 - lid_tab_ext/2 + 2.0, 0])
                chamfered_rrect(lid_tab_w, lid_tab_ext + 4.0, lid_white_t, 2.5, cb = 1.0, ct = 0);
        }

        // Top perimeter accent groove on Z = 0 face (45-deg V-groove, 1.0 mm deep)
        difference() {
            hull() {
                translate([0, 0, -eps])
                    linear_extrude(height = 0.01)
                        rrect_2d(shell_w - 15.0, shell_d - 15.0, shell_r - 7.5);
                translate([0, 0, 1.0])
                    linear_extrude(height = 0.01)
                        rrect_2d(shell_w - 17.0, shell_d - 17.0, shell_r - 8.5);
            }
            hull() {
                translate([0, 0, -2*eps])
                    linear_extrude(height = 0.01)
                        rrect_2d(shell_w - 20.2, shell_d - 20.2, shell_r - 10.1);
                translate([0, 0, 1.0 + eps])
                    linear_extrude(height = 0.01)
                        rrect_2d(shell_w - 18.2, shell_d - 18.2, shell_r - 9.1);
            }
        }
    }
}

// Baby Blue Food-Safe Lid Underside & Plug (Z = 3.6..14.0, zero overhangs)
module lid_blue_part(overlap = 0) {
    z_base = lid_white_t;                       // 3.6
    z_plug = z_base + lid_collar_t;             // 6.0
    in_w   = plug_w - 2 * plug_wall;            // 108.7
    in_d   = plug_d - 2 * plug_wall;            // 88.7
    in_r   = plug_r - plug_wall;                // 9.35

    difference() {
        union() {
            // Solid food-safe collar & sealed deck (Z = 3.6..6.0)
            translate([0, 0, z_base - overlap])
                linear_extrude(height = lid_collar_t + overlap)
                    rrect_2d(plug_collar_w, plug_collar_d, plug_collar_r);

            // Self-centering 45-deg inward transition (Z = 6.0..7.5)
            translate([0, 0, z_plug - eps])
                hull() {
                    linear_extrude(height = 0.01)
                        rrect_2d(plug_w + 3.0, plug_d + 3.0, plug_r + 1.5);
                    translate([0, 0, 1.5])
                        linear_extrude(height = 0.01)
                            rrect_2d(plug_w, plug_d, plug_r);
                }

            // Inner plug skirt (Z = 6.0..14.0) with 2.0 mm 45-deg lead-in chamfer at top
            translate([0, 0, z_plug - eps])
                chamfered_rrect(plug_w, plug_d, plug_h + eps, plug_r, cb = 0, ct = 2.0);

            // 6 subtle friction retention nubs on outer plug wall (Z = 9.2)
            nub_proj = lid_tol + lid_nub_interference; // 0.33 mm
            for (sx = [-1, 1]) {
                for (sy = [-1, 1]) {
                    translate([sx * 28.0, sy * (plug_d/2), z_plug + 3.2])
                        rotate([0, 0, sy > 0 ? 180 : 0])
                            snap_nose(width = 10.0, proj = nub_proj, h = 1.6);
                }
            }
            for (sx = [-1, 1]) {
                translate([sx * (plug_w/2), 0, z_plug + 3.2])
                    rotate([0, 0, sx > 0 ? 90 : -90])
                        snap_nose(width = 10.0, proj = nub_proj, h = 1.6);
            }
        }

        // Hollow plug interior (Z = 6.0..14.0) - 2.4 mm solid Baby Blue floor stays sealed
        translate([0, 0, z_plug])
            linear_extrude(height = plug_h + eps)
                rrect_2d(in_w, in_d, in_r);
    }
}

// ============================================================================
// 5. Baby Blue Spoon (prints flat on back at Z = 0, zero supports)
// ============================================================================

module spoon_part() {
    // Total length 115 mm along Y: handle (-60..0), neck (0..20), bowl (+15..+55)
    // Completely flat on Z = 0 from handle through bowl base (zero supports)
    difference() {
        union() {
            // Handle (Y = -60..0, Z = 0..3.6), tapers gently from 11.4 mm to 10.4 mm
            hull() {
                translate([0, -54.0, 0])
                    chamfered_rrect(10.4, 12.0, 3.6, 5.1, cb = 0, ct = 0.6);
                translate([0, -2.0, 0])
                    chamfered_rrect(11.4, 4.0, 3.6, 1.5, cb = 0, ct = 0.6);
            }

            // Tapered neck shoulder stop (Y = -0.5..14.0), widens 11.4 -> 15.2 mm to rest on Z=74 sleeve
            hull() {
                translate([0, -0.5, 0])
                    chamfered_rrect(11.4, 3.0, 3.6, 1.2, cb = 0, ct = 0.6);
                translate([0, 13.0, 0])
                    chamfered_rrect(15.2, 4.0, 4.5, 1.5, cb = 0, ct = 0.6);
            }

            // Seamless neck-to-bowl transition (joins shoulder smoothly into bowl rim & bottom pad)
            hull() {
                translate([0, 13.0, 0])
                    chamfered_rrect(14.5, 3.5, 4.5, 1.4, cb = 0, ct = 0.6);
                translate([0, 19.5, 0])
                    chamfered_rrect(10.0, 4.0, 10.5, 1.5, cb = 0, ct = 0.5);
                translate([0, 30.5, 0])
                    linear_extrude(height = 2.2)
                        rrect_2d(8.0, 4.0, 1.5);
            }

            // Smooth ergonomic bowl outer (Y = +15..+55, centered at Y = 35, 25x40x10.5 mm)
            hull() {
                translate([0, 35.0, 0])
                    linear_extrude(height = 0.2)
                        scale([1.0, 1.5]) circle(d = 10.0);
                translate([0, 35.0, 2.0])
                    linear_extrude(height = 0.2)
                        scale([1.0, 24.0/15.5]) circle(d = 15.5);
                translate([0, 35.0, 4.5])
                    linear_extrude(height = 0.2)
                        scale([1.0, 32.0/20.5]) circle(d = 20.5);
                translate([0, 35.0, 7.5])
                    linear_extrude(height = 0.2)
                        scale([1.0, 37.5/23.8]) circle(d = 23.8);
                translate([0, 35.0, 9.5])
                    linear_extrude(height = 1.0)
                        scale([1.0, 40.0/25.0]) circle(d = 25.0);
            }
        }

        // Hollow bowl interior (2.0 mm floor/wall) - cleanly carves inner junction
        hull() {
            translate([0, 35.0, 2.0])
                linear_extrude(height = 0.2)
                    scale([1.0, 1.5]) circle(d = 6.5);
            translate([0, 35.0, 4.5])
                linear_extrude(height = 0.2)
                    scale([1.0, 28.0/16.5]) circle(d = 16.5);
            translate([0, 35.0, 7.5])
                linear_extrude(height = 0.2)
                    scale([1.0, 33.5/19.8]) circle(d = 19.8);
            translate([0, 35.0, 10.5 + eps])
                linear_extrude(height = 0.5)
                    scale([1.0, 36.0/21.0]) circle(d = 21.0);
        }

        // Cute recessed teardrop dimple near handle bottom
        translate([0, -52.0, 2.2])
            hull() {
                translate([0, -2.0, 0]) cylinder(h = 2.0, d = 4.6);
                translate([0,  4.5, 0]) cylinder(h = 2.0, d = 2.2);
            }
    }
}

// ============================================================================
// Assembly & Print Plate Layouts
// ============================================================================

module assembled_view(explode = 0) {
    // White Shell
    color(col_white)
        shell_part();

    // Blue Tub
    color(col_blue)
        translate([0, 0, tub_z0 + explode * 0.6])
            tub_part();

    // Front Faceplate (rotated from flat print into vertical -Y slot)
    plate_y = -cav_d/2 - 0.15;
    plate_z = slot_z0 + 0.1 + plate_flange_h/2;
    translate([0, plate_y - explode * 0.9, plate_z])
        rotate([90, 0, 0]) {
            color(col_blue) faceplate_blue_part();
            color(col_white) faceplate_white_part();
        }

    // 1-Piece Lid (Z_print = 6.0 rests flush on tub_top = 131.2)
    lid_seat_z = tub_top + lid_white_t + lid_collar_t + lid_explode + explode * 1.4;
    translate([0, 0, lid_seat_z])
        rotate([0, 180, 0]) {
            color(col_white) lid_white_part();
            color(col_blue)  lid_blue_part(overlap = eps);
        }

    // Side Spoon in +X sleeve (handle X = 64.5..68.1 inside 64.1..68.5 slot; neck rests at Z = 74)
    color(col_blue)
        translate([64.5, 0, 74.0 + explode * 0.8])
            rotate([90, 0, 90])
                spoon_part();
}

// ============================================================================
// Main Dispatcher
// ============================================================================

if (part == "assembled") {
    assembled_view(explode = 0);
} else if (part == "exploded") {
    assembled_view(explode = 25);
} else if (part == "shell") {
    color(col_white) shell_part();
} else if (part == "tub") {
    color(col_blue) tub_part();
} else if (part == "faceplate") {
    color(col_blue) faceplate_blue_part();
    color(col_white) faceplate_white_part();
} else if (part == "faceplate_blue") {
    color(col_blue) faceplate_blue_part();
} else if (part == "faceplate_white") {
    color(col_white) faceplate_white_part();
} else if (part == "lid") {
    color(col_white) lid_white_part();
    color(col_blue)  lid_blue_part(overlap = eps);
} else if (part == "lid_white") {
    color(col_white) lid_white_part();
} else if (part == "lid_blue") {
    color(col_blue) lid_blue_part(overlap = 0);
} else if (part == "spoon") {
    color(col_blue) spoon_part();
} else if (part == "plate_blue") {
    // Fits comfortably inside 256 x 256 mm Bambu P2S bed (0 swaps)
    color(col_blue) {
        translate([-30, 0, 0]) tub_part();
        translate([ 65, 0, 0]) spoon_part();
    }
}
