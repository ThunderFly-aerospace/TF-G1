//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)
//@set_slicing_parameter(support_material, 1)

include <../../parameters.scad>
use <../888_1025.scad>

draft = false;

translate([0, 0, -bottom_cover_division[4]])
    rotate([0, -90, 0])
        part_888_1025_part_C(5, draft);
