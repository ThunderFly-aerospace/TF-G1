//@set_slicing_config(../../slicing/default.ini)
//@set_slicing_parameter(perimeters, 3)
//@set_slicing_parameter(fill_density, 10%)
//@set_slicing_parameter(top_solid_layers, 6)
//@set_slicing_parameter(bottom_solid_layers, 6)

include <../../parameters.scad>

use <../888_2016.scad>

        translate([-8, -17, 0])
            rotate([0, 0, 0])
                part_888_2016(draft=false);
        //translate([-30, 60, 0])
        //    rotate([0, 90, -90])
        //        part_888_2016_drill(draft=false);

        translate([8, 17, 0])
            rotate([0, 0, 0])
                part_888_2016(draft=false);
        //translate([30, 60, 0])
        //    rotate([0, 90, -90])
        //        part_888_2016_drill(draft=false);
/*

translate([50, 25, 0])
    part_888_2016_drill();

translate([42, -25, 0])
    part_888_2016_drill(); */
