// Parametric replacement for the kitchen extractor hood pipe 3MF.
// Dimensions are in millimetres; the pipe is open at both ends.
pipe_height = 85;
straight_section_height = 50;
flare_height = 10;
socket_height = 25;

pipe_outer_diameter = 102;
socket_outer_diameter = 122;
wall_thickness = 4.5;
$fn = 240;

assert(wall_thickness > 0, "wall_thickness must be greater than zero");
assert(pipe_outer_diameter > 2 * wall_thickness,
    "Pipe wall leaves no interior");
assert(socket_outer_diameter > 2 * wall_thickness,
    "Socket wall leaves no interior");
assert(straight_section_height > 0, "straight_section_height must be positive");
assert(flare_height > 0, "flare_height must be positive");
assert(socket_height > 0, "socket_height must be positive");
assert(pipe_height == straight_section_height + flare_height + socket_height,
    "pipe_height must equal the sum of its sections");

pipe_inner_radius = pipe_outer_diameter / 2 - wall_thickness;
socket_inner_radius = socket_outer_diameter / 2 - wall_thickness;
flare_end_height = straight_section_height + flare_height;

translate([0, 0, pipe_height])
    rotate([180, 0, 0])
        rotate_extrude()
            polygon(points = [
                [pipe_inner_radius, 0],
                [pipe_outer_diameter / 2, 0],
                [pipe_outer_diameter / 2, straight_section_height],
                [socket_outer_diameter / 2, flare_end_height],
                [socket_outer_diameter / 2, pipe_height],
                [socket_inner_radius, pipe_height],
                [socket_inner_radius, flare_end_height],
                [pipe_inner_radius, straight_section_height]
            ]);
