// ============================================================================
// Front Door Key & Garage Remote Holder
// Designed for Bambu Lab P2S (256 x 256 mm)
//   - Fits 10 3/4" (273 mm) max wall width: 204 x 132 x 31.4 mm (8.03" x 5.20")
//   - 4 ultra-strong sideways-printed drop-in key hooks with slot-cover shields
//   - 2 Craftsman garage remote pockets (79.2 x 46.8 x 16.2 mm)
//   - 100% hidden 2-screw tapered dovetail wall cleat
//   - Zero glue, zero supports (45 deg chamfers), minimal filament waste
// ============================================================================

/* [Part Selection] */
// Select which view or printable part to render
part = "assembled"; // [assembled, exploded, body, plate_hardware, hook, hooks_x4, wall_cleat, badges, badges_base, badges_text]

/* [Garage Remote Dimensions] */
// Remote width (mm)
remote_w = 79.2;
// Remote height (mm)
remote_h = 46.8;
// Remote depth / thickness without visor clip (mm)
remote_d = 16.2;
// Clearance per side in pocket width (mm)
remote_tol_w = 1.0;
// Clearance per side in pocket depth (mm)
remote_tol_d = 0.8;

/* [Labels & Text] */
// Left remote label
left_label = "Dave";
// Right remote label
right_label = "Sara";
// Font for raised badge text
label_font = "Liberation Sans:style=Bold";
// Text height (mm)
label_size = 7.5;

/* [Wall Mount & Screws] */
// Screw shank diameter (mm) - 4.4 mm for #8 / M4
screw_dia = 4.4;
// Countersunk flat-head diameter (mm)
screw_head_dia = 8.8;
// Horizontal center-to-center screw spacing (mm)
screw_spacing = 84.0;
// Horizontal leveling slot travel (mm)
screw_slot_travel = 2.4;

/* [Tolerances] */
// Clearance per side for hook in mortise socket (mm)
hook_tol = 0.25;
// Rear snap-retention detent bump depth on hook tongue (mm)
hook_detent_proj = 0.30;
// Clearance per side for nameplate badge in pocket dovetail (mm)
badge_tol = 0.20;
// Side snap-retention detent bump depth on nameplate badges (mm)
badge_detent_proj = 0.35;
// Clearance per side on rear tapered dovetail wall cleat (mm)
cleat_tol = 0.30;

/* [Preview] */
// Show semi-transparent garage remotes in assembled/exploded preview
show_remotes = true;
// Explode offset distance (mm)
explode_dist = 26.0;
// Curve resolution
curve_fn = 48;

/* [Hidden] */
$fn = curve_fn;
eps = 0.05;

// Colors
col_body   = "#4A4E54";
col_cleat  = "#7E858D";
col_accent = "#F0F0EC";
col_remote = "#686C70";
col_btn_l  = "#2A546C";
col_btn_r  = "#B5AA99";

// Backplate Dimensions (Wall Coordinates: X centered, Y=0 at wall, Front = -Y, Up = +Z)
bp_w = 204.0;
bp_h = 132.0;
bp_t = 9.6;
bp_chamfer = 4.0;

// Remote Pocket Dimensions
cav_w = remote_w + 2 * remote_tol_w;           // 80.8
cav_d = remote_d + 2 * remote_tol_d;           // 17.4
p_side_wall = 2.6;
p_outer_w = cav_w + 2 * p_side_wall;           // 86.0
p_gap = 12.0;
p_center_x = p_outer_w / 2 + p_gap / 2;        // 49.0

p_badge_back = 2.0;                            // continuous solid wall behind badge
badge_base_t = 2.0;                            // 45 deg dovetail depth (10 layers @ 0.20 mm)
p_front_wall = p_badge_back + badge_base_t;    // 4.0
p_depth = cav_d + p_front_wall;                // 21.4 (front face at Y = -30.4)
p_bevel = 2.0;                                 // symmetric 2.0 mm front corner bevels

p_floor_z0 = 75.0;
p_floor_t = 4.0;
p_floor_z1 = p_floor_z0 + p_floor_t;           // 79.0
p_inner_h = 31.0;
p_top_z = p_floor_z1 + p_inner_h;              // 110.0
p_chamfer_z0 = p_floor_z0 - p_depth;           // 53.6 (45 deg underside)

// Vertical 45 deg Dovetail Badge Pocket + Clean U-Cutout
badge_slot_z0 = 76.2;
badge_slot_h = 13.0;
badge_slot_z1 = badge_slot_z0 + badge_slot_h;  // 89.2 (10.2 mm above pocket floor)
badge_back_w = 68.0;                           // at Y = -(bp_t + cav_d + p_badge_back) = -28.4
badge_front_w = 64.0;                          // at Y = -(bp_t + p_depth) = -30.4

// Drop-In Mortise Hook Socket Dimensions
hook_xs = [-75.0, -25.0, 25.0, 75.0];
hook_w = 9.0;
slot_w = hook_w + 2 * hook_tol;                // 9.50
hook_d0 = 2.8;                                 // distance from wall to rear of pocket
hook_bridge_d0 = 6.6;                          // distance from wall to rear of front bridge
hook_z_bot = 8.0;
hook_z_mid = 18.0;
hook_z_track_top = 35.0;

// Hidden Stepped-Lip Tapered T-Dovetail Rear Cavity
cav_rear_d = 5.8;
cav_lip_t = 2.0;
cav_entry_w = 130.0;
cav_entry_z0 = 54.0;
cav_entry_z1 = 81.0;
cav_dt_z0 = 88.0;
cav_dt_z1 = 114.0;
cav_dt_roof_z = 119.8;
cav_neck_w_bot = 116.6;
cav_neck_w_top = 112.2;

// Heavy-Duty Stepped-Lip Wall Cleat Dimensions
cleat_t = 5.4;
cleat_lip_t = 2.0;
cleat_h = 24.0;
cleat_taper_per_mm = (cav_neck_w_bot - cav_neck_w_top) / (cav_dt_z1 - cav_dt_z0);
cleat_neck_w_bot = cav_neck_w_bot - 2 * cleat_tol; // 116.0 (flange 122.8)
cleat_neck_w_top = cleat_neck_w_bot - cleat_taper_per_mm * cleat_h; // 111.94

// Nameplate Badge Dimensions (flat print coordinates: Z=0 at back, Z=2.00 front of base)
badge_h = 12.8;
badge_print_back_w = badge_back_w - 2 * badge_tol;   // 67.6
badge_print_front_w = badge_front_w - 2 * badge_tol; // 63.6
badge_text_t = 1.00;                                 // Z = 2.00..3.00 (5 layers @ 0.20 mm)

// ============================================================================
// Helpers
// ============================================================================

module chamfered_rect_2d(w, h, c) {
    hw = w / 2;
    hh = h / 2;
    polygon([
        [-hw + c, -hh],
        [ hw - c, -hh],
        [ hw,     -hh + c],
        [ hw,      hh - c],
        [ hw - c,  hh],
        [-hw + c,  hh],
        [-hw,      hh - c],
        [-hw,     -hh + c]
    ]);
}

// Pocket outer plan in (X, Y) with wall-attached back at Y = -bp_t + eps and front at Y = -(bp_t + p_depth)
module pocket_plan_2d(w, d, bev) {
    hw = w / 2;
    y_back = -bp_t + eps;
    y_front = -(bp_t + d);
    polygon([
        [-hw,       y_back],
        [ hw,       y_back],
        [ hw,       y_front + bev],
        [ hw - bev, y_front],
        [-hw + bev, y_front],
        [-hw,       y_front + bev]
    ]);
}

// Thin horizontal 2D stepped-lip T-dovetail slice extruded 0.01 mm in Z for manifold hull()
// Wall face at Y=0, straight lip_t, then widening at 45 deg into -Y
module stepped_cleat_slice_wall(w_neck, lip_t, depth, z_pos) {
    hw_n = w_neck / 2;
    hw_f = hw_n + (depth - lip_t);
    translate([0, 0, z_pos])
        linear_extrude(height = 0.01)
            polygon([
                [-hw_n,  eps],
                [ hw_n,  eps],
                [ hw_n, -lip_t],
                [ hw_f, -depth],
                [-hw_f, -depth],
                [-hw_n, -lip_t]
            ]);
}

// ============================================================================
// Main Body (Upright Print: Y=0 on wall, Front = -Y, Z=0 on build plate)
// ============================================================================

module pocket_outer_solid() {
    // 45 deg support-free underside chamfer
    hull() {
        translate([-p_outer_w / 2, -bp_t, p_chamfer_z0])
            cube([p_outer_w, eps + 0.01, 0.01]);
        translate([0, 0, p_floor_z0])
            linear_extrude(height = 0.01)
                pocket_plan_2d(p_outer_w, p_depth, p_bevel);
    }
    // Pocket body from floor to top
    translate([0, 0, p_floor_z0])
        linear_extrude(height = p_top_z - p_floor_z0)
            pocket_plan_2d(p_outer_w, p_depth, p_bevel);
}

module pocket_cutout() {
    y_front = -(bp_t + p_depth);
    y_badge_back = -(bp_t + cav_d + p_badge_back);

    // Remote cavity
    translate([-cav_w / 2, -(bp_t + cav_d), p_floor_z1])
        cube([cav_w, cav_d, p_inner_h + eps]);

    // 45 deg vertical dovetail badge pocket (Z = 76.2 .. 89.2)
    translate([0, 0, badge_slot_z0])
        linear_extrude(height = badge_slot_h + eps)
            polygon([
                [-badge_back_w / 2,        y_badge_back],
                [ badge_back_w / 2,        y_badge_back],
                [ badge_front_w / 2 - eps, y_front - eps],
                [-badge_front_w / 2 + eps, y_front - eps]
            ]);

    // Twin side snap-detent V-notches for positive badge lock (20.6 deg, support-free)
    for (sx = [-1, 1]) {
        translate([sx * badge_back_w / 2, y_badge_back - 1.2, badge_slot_z0 + badge_slot_h / 2])
            rotate([-90, 0, 0])
                linear_extrude(height = 1.2)
                    polygon([
                        [-sx * eps,   -1.2],
                        [ sx * 0.45,   0.0],
                        [-sx * eps,    1.2]
                    ]);
    }

    // Clean unsplit U-cutout above badge pocket (Z = 89.2 .. 110.0 + eps)
    translate([-badge_back_w / 2, y_front - eps, badge_slot_z1])
        cube([badge_back_w, p_front_wall + 2 * eps, p_top_z - badge_slot_z1 + eps]);
}

module hook_socket_cutout() {
    // Lower enclosed pocket (leaving rear wall Y=0..-2.8 and front bridge Y=-6.6..-9.0)
    translate([-slot_w / 2, -hook_bridge_d0, hook_z_bot])
        cube([slot_w, hook_bridge_d0 - hook_d0, hook_z_mid - hook_z_bot + eps]);

    // Rear 45 deg detent V-notch at Z = 12.5
    translate([-slot_w / 2, -hook_d0 - eps, 12.5])
        rotate([0, 90, 0])
            linear_extrude(height = slot_w)
                polygon([
                    [-1.2,  0],
                    [ 0.0,  0.40 + eps],
                    [ 1.2,  0]
                ]);

    // Upper insertion track
    translate([-slot_w / 2, -(bp_t + eps), hook_z_mid])
        cube([slot_w, bp_t - hook_d0 + eps, hook_z_track_top - hook_z_mid]);

    // Support-free 45 deg track roof
    hull() {
        translate([-slot_w / 2, -(bp_t + eps), hook_z_track_top])
            cube([slot_w, bp_t - hook_d0 + eps, 0.01]);
        translate([-slot_w / 2, -(bp_t + eps), hook_z_track_top + (bp_t - hook_d0)])
            cube([slot_w, 0.01 + eps, 0.01]);
    }
}

module rear_dovetail_cavity() {
    // Open entry zone (Z = 54.0 .. 81.0)
    translate([-cav_entry_w / 2, -cav_rear_d, cav_entry_z0])
        cube([cav_entry_w, cav_rear_d + eps, cav_entry_z1 - cav_entry_z0]);

    // Support-free 43.7 deg lead-in ramp (Z = 81.0 .. 88.0)
    hull() {
        translate([-cav_entry_w / 2, -cav_rear_d, cav_entry_z1])
            cube([cav_entry_w, cav_rear_d + eps, 0.01]);
        stepped_cleat_slice_wall(cav_neck_w_bot, cav_lip_t, cav_rear_d, cav_dt_z0);
    }

    // Tapered T-dovetail locking zone (Z = 88.0 .. 114.0)
    hull() {
        stepped_cleat_slice_wall(cav_neck_w_bot, cav_lip_t, cav_rear_d, cav_dt_z0);
        stepped_cleat_slice_wall(cav_neck_w_top, cav_lip_t, cav_rear_d, cav_dt_z1);
    }

    // Support-free 45 deg roof (Z = 114.0 .. 119.8)
    hull() {
        stepped_cleat_slice_wall(cav_neck_w_top, cav_lip_t, cav_rear_d, cav_dt_z1);
        translate([-cav_neck_w_top / 2, -0.01, cav_dt_roof_z])
            cube([cav_neck_w_top, 0.01 + eps, 0.01]);
    }
}

module body_part() {
    color(col_body)
    difference() {
        union() {
            // Chamfered backplate (Y = 0 .. -bp_t)
            translate([0, 0, bp_h / 2])
                rotate([90, 0, 0])
                    linear_extrude(height = bp_t)
                        chamfered_rect_2d(bp_w, bp_h, bp_chamfer);

            // Two integrated remote pockets
            for (sx = [-1, 1]) {
                translate([sx * p_center_x, 0, 0])
                    pocket_outer_solid();
            }
        }

        // Cut pocket cavities & dovetail badge slots
        for (sx = [-1, 1]) {
            translate([sx * p_center_x, 0, 0])
                pocket_cutout();
        }

        // Cut 4 drop-in mortise hook sockets
        for (hx = hook_xs) {
            translate([hx, 0, 0])
                hook_socket_cutout();
        }

        // Cut hidden rear tapered dovetail cavity
        rear_dovetail_cavity();
    }
}

// ============================================================================
// Ultra-Strong Sideways-Printed Key Hook (with Front Slot-Cover Shield)
// ============================================================================

// 2D profile in (d, z) where d = distance forward from wall (-Y), z = height
module hook_2d_profile() {
    union() {
        // Rear tongue (d = 3.0..6.4, z = 8.3..18.0) with 45 deg bottom lead-in chamfer
        polygon([
            [3.0, 8.9],
            [3.6, 8.3],
            [5.8, 8.3],
            [6.4, 8.9],
            [6.4, 18.0],
            [3.0, 18.0]
        ]);

        // Rear 45 deg detent bump at z = 12.5
        polygon([
            [3.0 + eps, 11.5],
            [3.0 - hook_detent_proj, 12.5],
            [3.0 + eps, 13.5]
        ]);

        // Spine resting on front bridge (d = 3.0..9.6, z = 18.0..24.5)
        translate([3.0, 18.0])
            square([6.6, 6.5]);

        // Front slot-cover shield (d = 9.75..12.0, z = 14.0..42.0) with 45 deg top bevel
        polygon([
            [9.75, 14.0],
            [12.0, 14.0],
            [12.0, 39.75],
            [9.75, 42.0]
        ]);

        // J-hook arm & upturned tip
        difference() {
            union() {
                // Bridge connection into J-arm
                translate([9.6, 18.0])
                    square([5.6, 6.5]);
                // Outer J-curve
                translate([20.6, 20.0])
                    circle(r = 11.2);
                // Upturned tip
                hull() {
                    translate([28.9, 20.0]) circle(r = 2.9);
                    translate([28.9, 24.0]) circle(r = 2.9);
                }
            }
            // Inner saddle cutout (10.8 mm wide, 5.8 mm solid bottom & tip)
            hull() {
                translate([20.6, 20.0]) circle(r = 5.4);
                translate([20.6, 32.0]) circle(r = 5.4);
            }
        }
    }
}

// Hook in flat sideways print orientation (Z_print = 0 .. hook_w)
module hook_print() {
    color(col_body)
    linear_extrude(height = hook_w)
        hook_2d_profile();
}

// Hook in wall orientation (centered on X=0, sticking out into -Y)
module hook_wall() {
    color(col_body)
    translate([hook_w / 2, 0, 0])
        rotate([90, 0, -90])
            linear_extrude(height = hook_w)
                hook_2d_profile();
}

// ============================================================================
// Hidden Stepped-Lip Tapered T-Dovetail Wall Cleat (Built in Flat Print Coords)
// ============================================================================

module cleat_stepped_xz_slice(w_neck, lip_t, depth, y_pos) {
    hw_n = w_neck / 2;
    hw_f = hw_n + (depth - lip_t);
    translate([0, y_pos, 0])
        rotate([-90, 0, 0])
            linear_extrude(height = 0.01)
                polygon([
                    [-hw_n,  0],
                    [ hw_n,  0],
                    [ hw_n, -lip_t],
                    [ hw_f, -depth],
                    [-hw_f, -depth],
                    [-hw_n, -lip_t]
                ]);
}

module wall_cleat_solid_print() {
    color(col_cleat)
    difference() {
        // Tapered stepped-lip T-dovetail (Y = 0 .. 24.0, Z = 0 .. 5.4)
        hull() {
            cleat_stepped_xz_slice(cleat_neck_w_bot, cleat_lip_t, cleat_t, 0);
            cleat_stepped_xz_slice(cleat_neck_w_top, cleat_lip_t, cleat_t, cleat_h);
        }

        // Two horizontally slotted 90 deg countersunk screw holes
        cs_h = (screw_head_dia - screw_dia) / 2;
        for (sx = [-1, 1]) {
            translate([sx * screw_spacing / 2, cleat_h / 2, 0]) {
                // Thru-slot
                hull() {
                    for (dx = [-screw_slot_travel / 2, screw_slot_travel / 2]) {
                        translate([dx, 0, -eps])
                            cylinder(d = screw_dia, h = cleat_t + 2 * eps);
                    }
                }
                // 90 deg countersink (sub-flush by 0.4 mm at Z = cleat_t)
                hull() {
                    for (dx = [-screw_slot_travel / 2, screw_slot_travel / 2]) {
                        translate([dx, 0, cleat_t - 0.4 - cs_h])
                            cylinder(d1 = screw_dia, d2 = screw_head_dia, h = cs_h + eps);
                        translate([dx, 0, cleat_t - 0.4])
                            cylinder(d = screw_head_dia, h = 0.4 + eps);
                    }
                }
            }
        }

        // Subtle "UP" orientation mark debossed 0.4 mm on front face (Z = cleat_t)
        translate([0, cleat_h / 2, cleat_t - 0.4])
            linear_extrude(height = 0.5)
                text("UP", size = 5.0, font = label_font, halign = "center", valign = "center");
    }
}

// Wall cleat in wall orientation (Y=0 at wall, front at Y=-4.6, Z=92.0..118.6)
module wall_cleat_wall() {
    translate([0, 0, cav_dt_z0])
        rotate([90, 0, 0])
            wall_cleat_solid_print();
}

// ============================================================================
// Two-Color Nameplate Badges (45 deg Dovetail, Support-Free)
// ============================================================================

module badge_base_single() {
    color(col_body)
    union() {
        // 45 deg dovetail base (Z = 0 .. 2.00, 10 layers @ 0.20 mm)
        hull() {
            translate([-badge_print_back_w / 2, -badge_h / 2, 0])
                cube([badge_print_back_w, badge_h, 0.01]);
            translate([-badge_print_front_w / 2, -badge_h / 2, badge_base_t - 0.01])
                cube([badge_print_front_w, badge_h, 0.01]);
        }
        // Twin side snap-detent nubs (click into pocket cheek V-notches)
        if (badge_detent_proj > 0) {
            for (sx = [-1, 1]) {
                translate([sx * badge_print_back_w / 2, 0, 0])
                    linear_extrude(height = 1.0)
                        polygon([
                            [-sx * eps,              -1.0],
                            [ sx * badge_detent_proj, 0.0],
                            [-sx * eps,               1.0]
                        ]);
            }
        }
    }
}

module badge_text_single(txt) {
    color(col_accent)
    translate([0, 0, badge_base_t])
        linear_extrude(height = badge_text_t)
            text(txt, size = label_size, font = label_font, halign = "center", valign = "center");
}

// Badge in wall orientation (back at Y = -28.4, front at Y = -30.4, text faces -Y)
module badge_wall(txt) {
    translate([0, -(bp_t + cav_d + p_badge_back), badge_slot_z0 + badge_h / 2])
        rotate([90, 0, 0]) {
            badge_base_single();
            badge_text_single(txt);
        }
}

// ============================================================================
// Ghost Craftsman Remote (Preview Only, Front = -Y)
// ============================================================================

module ghost_remote(btn_col) {
    %union() {
        color(col_remote, 0.55)
            translate([-remote_w / 2, -remote_d, 0])
                cube([remote_w, remote_d, remote_h]);
        // Button 1: large left paddle (x = 12.7..34.0 from left edge, z = 9.4..46.8)
        color(btn_col, 0.75)
            translate([0, -remote_d, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = 1.2)
                        hull() {
                            translate([-remote_w / 2 + 23.35, 20.05])
                                circle(r = 10.65);
                            translate([-remote_w / 2 + 12.7, 20.05])
                                square([21.3, 26.75]);
                        }
        // Button 2: medium round (x = 46.0 from left edge, z = 22.5, d = 13.0)
        color(btn_col, 0.75)
            translate([-remote_w / 2 + 46.0, -remote_d, 22.5])
                rotate([90, 0, 0])
                    cylinder(d = 13.0, h = 1.2);
        // Button 3: small round (x = 61.0 from left edge, z = 22.5, d = 10.0)
        color(btn_col, 0.75)
            translate([-remote_w / 2 + 61.0, -remote_d, 22.5])
                rotate([90, 0, 0])
                    cylinder(d = 10.0, h = 1.2);
    }
}

// ============================================================================
// Print Plates & Assembly Views
// ============================================================================

module plate_hardware_part() {
    // Wall cleat flat at Y = 18..45
    translate([0, 18, 0])
        wall_cleat_solid_print();

    // 4x hooks flat on their sides at Y = -44..-12
    for (i = [0 : 3]) {
        translate([-57 + i * 38, -44, 0])
            hook_print();
    }
}

module badges_base_part() {
    translate([-40, 0, 0]) badge_base_single();
    translate([ 40, 0, 0]) badge_base_single();
}

module badges_text_part() {
    translate([-40, 0, 0]) badge_text_single(left_label);
    translate([ 40, 0, 0]) badge_text_single(right_label);
}

module assembled_view(exp = 0) {
    body_part();

    // Wall cleat
    translate([0, exp, 0])
        wall_cleat_wall();

    // 4x hooks
    for (hx = hook_xs) {
        translate([hx, -exp * 0.4, exp * 0.8])
            hook_wall();
    }

    // 2x badges (Dave on left -X, Sara on right +X)
    translate([-p_center_x, 0, exp * 1.1]) badge_wall(left_label);
    translate([ p_center_x, 0, exp * 1.1]) badge_wall(right_label);

    // Optional ghost remotes
    if (show_remotes) {
        translate([-p_center_x, -(bp_t + remote_tol_d), p_floor_z1 + exp * 1.5])
            ghost_remote(col_btn_l);
        translate([ p_center_x, -(bp_t + remote_tol_d), p_floor_z1 + exp * 1.5])
            ghost_remote(col_btn_r);
    }
}

// ============================================================================
// Part Dispatcher
// ============================================================================

if (part == "assembled") {
    assembled_view(0);
} else if (part == "exploded") {
    assembled_view(explode_dist);
} else if (part == "body") {
    body_part();
} else if (part == "plate_hardware") {
    plate_hardware_part();
} else if (part == "hook") {
    hook_print();
} else if (part == "hooks_x4") {
    for (i = [0 : 3]) {
        translate([-57 + i * 38, 0, 0])
            hook_print();
    }
} else if (part == "wall_cleat") {
    wall_cleat_solid_print();
} else if (part == "badges") {
    badges_base_part();
    badges_text_part();
} else if (part == "badges_base") {
    badges_base_part();
} else if (part == "badges_text") {
    badges_text_part();
}
