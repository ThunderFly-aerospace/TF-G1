//improving rendering speed.
draft = $preview;   // sets rendering quality to draft.
$fs = draft ? 5 : 0.5;
$fa = 10;


module part_666_1014(draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;

    
difference(){

    translate([-(width_666_1014/2),-(depth_666_1014 - tube_for_undercarriage_outer_diameter/2 - coupling_wall_thickness_undercarriage),0])
        cube([width_666_1014,depth_666_1014,height_666_1014]);

	//tube
    translate ([0,0,- global_clearance/2])
        cylinder(h = height_666_1014 + global_clearance,r = tube_for_undercarriage_outer_diameter/2, $fn = draft ? 100 : 200);

    //bevelled edge
    translate([width_666_1014/2+sqrt(2)*coupling_wall_thickness_undercarriage,0,- global_clearance/2])
        rotate([0,0,45])
           cube([width_666_1014,width_666_1014,height_666_1014 + global_clearance]);

mirror([1,0,0])
    translate([width_666_1014/2+sqrt(2)*coupling_wall_thickness_undercarriage,0,- global_clearance/2])
        rotate([0,0,45])
            cube([width_666_1014,width_666_1014,height_666_1014 + global_clearance]);

    translate([-(width_666_1014/2) - global_clearance/2,- depth_666_1014 + height_666_1014/2-sqrt(2)*coupling_wall_thickness_undercarriage,height_666_1014/2])
        rotate([-135,0,0])
            cube([width_666_1014 + global_clearance, height_666_1014,height_666_1014]);
   
   translate([-(width_666_1014/2) - global_clearance/2, - depth_666_1014 + height_666_1014/2-sqrt(2)*coupling_wall_thickness_undercarriage,height_666_1014/2])  
        rotate([45,0,0])
            cube([width_666_1014 + global_clearance,height_666_1014,height_666_1014]);  


    // middle cut
    translate ([-0.25,- depth_666_1014,- global_clearance/2])
        cube ([0.5,depth_666_1014*2,height_666_1014 + global_clearance]);

    //screw
    translate([-width_666_1014/2 - global_clearance/2,-(thickness_between_tubes_undercarriage + tube_for_undercarriage_outer_diameter/2 + M4_screw_diameter/2), height_666_1014/2])
        rotate([0,90,0])
            cylinder(h = width_666_1014 + global_clearance,r = M4_screw_diameter/2, $fn = draft ? 10 : 20);

    translate([-width_666_1014/2,0,height_666_1014/4])
        rotate ([0,90,0])
            cylinder(h = width_666_1014, r = M3_screw_diameter/2, $fn = draft ? 10 :20 );

	translate([-width_666_1014/2,0,height_666_1014 - height_666_1014/4])
        rotate ([0,90,0])
            cylinder(h = width_666_1014, r = M3_screw_diameter/2, $fn = draft ? 10 :20 );


	//nut
	translate([-width_666_1014/2 - global_clearance, 0, height_666_1014/4])
	   rotate([0,90,0])
	      cylinder (h = M3_nut_height + global_clearance, r = M3_nut_diameter/2, $fn = 6);
    
    translate([width_666_1014/2 - M3_nut_height, 0, height_666_1014/4])
	   rotate([0,90,0])
	       cylinder (h = M3_nut_height + global_clearance, r = M3_nut_diameter/2, $fn = 6);

	translate([-width_666_1014/2 - global_clearance, 0, height_666_1014 - height_666_1014/4])
	   rotate([0,90,0])
	      cylinder (h = M3_nut_height + global_clearance, r = M3_nut_diameter/2, $fn = 6);
    
    translate([width_666_1014/2 - M3_nut_height, 0, height_666_1014 - height_666_1014/4])
	   rotate([0,90,0])
	       cylinder (h = M3_nut_height + global_clearance, r = M3_nut_diameter/2, $fn = 6);

	translate([width_666_1014/2 - M4_nut_height,-(thickness_between_tubes_undercarriage + tube_for_undercarriage_outer_diameter/2 + M4_screw_diameter/2), height_666_1014/2])
	   rotate([0,90,0])
	     cylinder (h = M4_nut_height + global_clearance, r = M4_nut_diameter/2, $fn = 6);

    }
}


module part_666_1014_drillhelper(draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;

    
difference(){

    translate([-(width_666_1014_drillhelper/2),-(depth_666_1014 - tube_for_undercarriage_outer_diameter/2 - coupling_wall_thickness_undercarriage),-5])
       		cube([width_666_1014_drillhelper,depth_666_1014,height_666_1014 + 10]);

    //tube
    translate ([0,0,- global_clearance/2 - 5])
       		cylinder(h = height_666_1014 + global_clearance + 10,r = tube_for_undercarriage_outer_diameter/2, $fn = draft ? 100 : 200);


    // middle cut
    translate ([-global_clearance,- depth_666_1014,- global_clearance/2 - 5])
        	cube ([2* global_clearance, depth_666_1014*2,height_666_1014 + global_clearance + 10]);

    //screw
    translate([-width_666_1014_drillhelper/2 - global_clearance/2,-(thickness_between_tubes_undercarriage + tube_for_undercarriage_outer_diameter/2 + M4_screw_diameter/2), height_666_1014/2])
        rotate([0,90,0])
            cylinder(h = width_666_1014_drillhelper + global_clearance,r = M3_screw_diameter/2, $fn = draft ? 10 : 20);

    translate([-width_666_1014_drillhelper/2 - global_clearance/2,0,height_666_1014/4])
        rotate ([0,90,0])
            cylinder(h = width_666_1014_drillhelper + global_clearance, r = M3_screw_diameter/2, $fn = draft ? 10 :20 );

	translate([-width_666_1014_drillhelper/2 - global_clearance/2,0,height_666_1014 - height_666_1014/4])
        rotate ([0,90,0])
            cylinder(h = width_666_1014_drillhelper+global_clearance, r = M3_screw_diameter/2, $fn = draft ? 10 :20 );

    }
}


module part_666_1014_A(draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;

    difference(){
        part_666_1014(draft);

        translate ([0,- depth_666_1014,- global_clearance/2])
            cube ([width_666_1014,depth_666_1014*2,height_666_1014 + global_clearance]);
    }
}


module part_666_1014_B(draft){
    $fs = $preview ? 5 : 0.5; $fa = 10;


    difference(){
        part_666_1014(draft);

        translate ([-width_666_1014, -depth_666_1014, -global_clearance/2])
           cube([width_666_1014, depth_666_1014*2, height_666_1014 + global_clearance]);
    }
}



		//666_1014(draft);

//translate([0,30,0])
		part_666_1014_drillhelper(draft);

include <../parameters.scad>
