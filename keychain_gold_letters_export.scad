text_input = "Rita";
font = "Liberation Sans:style=Bold";
size = 20;
base_thickness = 2.2;
text_thickness = 1.8;
$fn = 96;

translate([0, 0, base_thickness])
    linear_extrude(height=text_thickness)
        text(text_input, size=size, font=font, halign="left", valign="center");

