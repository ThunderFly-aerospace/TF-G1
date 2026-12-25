//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>

use <../888_1030.scad>
use <../888_1031.scad>
$fn = 80;

translate([-20, 0, 0])
    part_888_1030();

translate([0, 20, 0])
    rotate([-90, 0, 0])
        translate([0, -beam_width/2 - pilon_pipe_diameter-15, 0])
            part_888_1031();

mirror([0, 1, 0])
translate([0, 20, 0])
    rotate([-90, 0, 0])
        translate([0, -beam_width/2 - pilon_pipe_diameter-15, 0])
            part_888_1031();
