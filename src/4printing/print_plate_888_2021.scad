//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>
use <../888_2021.scad>

translate([-10, -10, 0])
    rotate([0, 90, 180])
        part_888_2021(draft=false);

translate([-50, 9, 0])
    rotate([180, -90, 0])
        part_888_2021(draft=false);
