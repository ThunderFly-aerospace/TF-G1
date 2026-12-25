//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 3)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>
use <../888_2013.scad>


difference(){
    union(){
        translate([10, 0, 0])
            part_888_2013(rotate = 1, left = 1);
        translate([-60, 0, 0])
            rotate([0, 0, 0])
                part_888_2013(rotate = 1, left = 1);
        translate([50, -40, 0])
            rotate([0, 0, 180])
                part_888_2013(rotate = 1, left = 0);
        translate([-20, -40, 0])
            rotate([0, 0, 180])
                part_888_2013(rotate = 1, left = 0);
    }
}
