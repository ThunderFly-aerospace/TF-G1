//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 1)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)
//@set_slicing_parameter(support_material, 1)

include <../../parameters.scad>
use <../888_1024.scad>

draft = false;

// zadni dil krytu pylonu, tiskne se vzhuru nohama
rotate([0, 180, 0])
    part_888_1024_rear(draft);
