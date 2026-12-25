draft = $preview;

use <../lib/stdlib/naca4.scad>
include <../../parameters.scad>


use <../666_1027.scad>
use <../888_1018.scad>
use <../888_1019.scad>

use <../888_2002.scad>
use <../888_2003.scad>
use <../888_2004.scad>
use <../888_2005.scad>
use <../888_2006.scad>
use <../888_2007.scad>


difference(){
    union(){
      color([0.1, 0.1, 0.1, 0.2])
        translate([70, 0, 0]){
            part_888_2005();
            rotate([0,0,180])
              part_888_2006();
        }

        //translate([70,0,-25.8])
        //  difference()
        //  {
        //      cylinder(h=150, d = main_tube_outer_diameter, $fn = 100);
        //      cylinder(h=150, d = main_tube_inner_diameter, $fn = 100);
        //  }
    }

    translate([-200, 0, -100])
        cube(200);
}
color([0.2, 0.4, 0.4, 0.5])
  translate([0,0,80])
    rotate([90,0,0])
        part_666_1027();

color([1, 0.6, 0.2, 1])
  translate([0,0,70])
    rotate([0,0,0]){
        part_888_1018();
        mirror([0,1,0])
            part_888_1018(draft);
    }


    color([1, 0.6, 0.8, 1])
        translate([-4,122,50])
            part_888_1019();


//translate([20,22,72])
//rotate([180,0,0])
//    part_888_1019();
