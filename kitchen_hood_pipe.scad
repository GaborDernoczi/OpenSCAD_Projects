// Straight, open-ended kitchen extractor hood pipe.
// Dimensions are in millimetres.
pipe_height = 80;
pipe_outer_diameter = 101;
wall_thickness = 4.5;
$fn = 240;

assert(pipe_height > 0, "pipe_height must be positive");
assert(wall_thickness > 0, "wall_thickness must be greater than zero");
assert(pipe_outer_diameter > 2 * wall_thickness,
    "Pipe wall leaves no interior");

difference() {
    cylinder(h = pipe_height, d = pipe_outer_diameter);
    translate([0, 0, -0.1])
        cylinder(h = pipe_height + 0.2,
            d = pipe_outer_diameter - 2 * wall_thickness);
}
