/* [Text] */

text_input = "Rita";

font = "Liberation Sans:style=Bold";

// Font size
size = 20; // [10:60]

/* [Look] */
// Border width around the letters
outline_width = 3; // [1:6]

// Thickness of the background layer
base_thickness = 2.2; // [1:5]

// Extra height of the letters on top 
text_thickness = 1.8; // [1:6]

/* [Ring] */
// Outer diameter of the ring tab on the left
ring_outer_diameter = 14; // [8:24]

// Diameter of the hole for the keyring
ring_hole_diameter = 6; // [3:12]

// How far the ring and hole sit to the left of the text start
ring_offset_from_text = 2; // [-6:6]

/* [Hidden] */
$fn = 96;
export_base = true;
export_letters = true;
show_model = true;

// --- 2D text shape as the base ---
module text_shape() {
    text(text_input, size = size, font = font, halign = "left", valign = "center");
}

// --- Text position: with halign="left", valign="center" the left edge sits
// at x=0 and the vertical center sits at y=0 automatically - no measuring needed ---
text_left     = 0;
text_center_y = 0;

// --- Background: follows the outline of every letter with an even border ---
module base_outline_2d() {
offset(r = outline_width)
        text_shape();
}

// --- Ring tab on the left, position directly controlled by ring_offset_from_text ---
module ring_tab_2d() {
translate([text_left - ring_offset_from_text, text_center_y, 0])
circle(d = ring_outer_diameter);
}

// --- Full 2D silhouette: background + ring tab, hole cut out ---
module keychain_outline_2d() {
difference() {
union() {
            base_outline_2d();
            ring_tab_2d();
        }
translate([text_left - ring_offset_from_text, text_center_y, 0])
circle(d = ring_hole_diameter);
    }
}

// --- Assembly in 3D: two layers, like in the reference picture ---
module keychain() {
// Bottom layer: background outline (follows the letters) + ring -> black
if (export_base)
color("black")
        linear_extrude(height = base_thickness)
            keychain_outline_2d();

// Top layer: just the letters themselves, raised -> gold
if (export_letters)
color("gold")
translate([0, 0, base_thickness])
            linear_extrude(height = text_thickness)
                text_shape();
}

if (show_model)
    keychain();
