text_input = "Rita";
font = "Liberation Sans:style=Bold";
size = 20;
outline_width = 3;
base_thickness = 2.2;
ring_outer_diameter = 14;
ring_hole_diameter = 6;
ring_offset_from_text = 2;
$fn = 96;

linear_extrude(height=base_thickness)
    difference() {
        union() {
            offset(r = outline_width)
                text(text_input, size=size, font=font, halign="left", valign="center");
            translate([-ring_offset_from_text, 0, 0])
                circle(d=ring_outer_diameter);
        }
        translate([-ring_offset_from_text, 0, 0])
            circle(d=ring_hole_diameter);
    }

