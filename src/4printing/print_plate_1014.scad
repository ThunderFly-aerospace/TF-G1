//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>

use <../666_1014.scad>

    translate([-2,0,0])
        rotate([0,-90,0])
            part_666_1014_A(draft=false);

    translate([2,0,0])
        rotate([0,90,0])
            part_666_1014_B(draft=false);