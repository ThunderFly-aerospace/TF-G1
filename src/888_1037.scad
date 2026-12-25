

// part to connect magnetic plate to autogyro


include <../parameters.scad>

module part_888_1037(draft = true) {
    difference() {
        // main body
        union() {
            // offset platform
            //translate([-part_888_1037_length/2+part_888_1037_offset/2,-part_888_1037_width/2,0])
            //cube([part_888_1037_length,part_888_1037_width,part_888_1037_height]);
            
            
            // rotation locking mechanism
            difference() {
                union() {
                    cylinder(d = part_888_1037_width+global_clearance+10, h = part_888_1037_height, $fn = draft?8:120);
                    
                    translate([0,0,-4.5])
                    intersection() {
                        cylinder(d = part_888_1037_width+global_clearance+10, h = part_888_1037_height+10, $fn = draft?8:120);
                        
                        for (i=[0:7]) rotate([0, 0, 45*i]){
                            linear_extrude(height = 10)
                            polygon(points=[[0,0],[part_888_1037_width+global_clearance+11,part_888_1037_teeth_width/2],[part_888_1037_width+global_clearance+11,-part_888_1037_teeth_width/2]]);
                        }
                    }
                }
                
                translate([0,0,-19.99])
                cylinder(d = part_888_1037_width+global_clearance, h = 20, $fn = draft?8:120);
            }
        }
        
        // magnetic plate screw holes
        translate([0,part_888_1037_mag_holes_width/2,-11])
        union() {
            cylinder(d=M4_screw_diameter, h=part_888_1037_height-layer, $fn = draft?8:80);
            
            // nut pocket
            translate([0,0,part_888_1037_mag_screw_depth+10])
            cylinder(d=M4_nut_diameter, h=part_888_1037_height+12, $fn=6);
        }
        
        translate([0,-part_888_1037_mag_holes_width/2,-11])
        union() {
            cylinder(d=M4_screw_diameter, h=part_888_1037_height-layer, $fn = draft?8:80);
            
            // nut pocket
            translate([0,0,part_888_1037_mag_screw_depth+10])
            cylinder(d=M4_nut_diameter, h=part_888_1037_height+12, $fn=6);
        }
        
        
        // autogyro screw holes
        translate([part_888_1037_offset,0,-10])
        union() {
            
            translate([beam_patern/2,beam_main_pipe_distance/2,-1])
            union() {
                cylinder(d=M3_screw_diameter, h=part_888_1037_height+12, $fn = draft?8:80);
                cylinder(d=M3_nut_diameter, h=part_888_1037_height-part_888_1037_ag_screw_depth+10, $fn=6);
            }
            
            translate([beam_patern/2,-beam_main_pipe_distance/2,-1])
            union() {
                cylinder(d=M3_screw_diameter, h=part_888_1037_height+12, $fn = draft?8:80);
                cylinder(d=M3_nut_diameter, h=part_888_1037_height-part_888_1037_ag_screw_depth+10, $fn=6);
            }
            
            translate([-beam_patern/2,beam_main_pipe_distance/2,-1])
            union() {
                cylinder(d=M3_screw_diameter, h=part_888_1037_height+12, $fn = draft?8:80);
                cylinder(d=M3_nut_diameter, h=part_888_1037_height-part_888_1037_ag_screw_depth+10, $fn=6);
            }
            
            translate([-beam_patern/2,-beam_main_pipe_distance/2,-1])
            union() {
                cylinder(d=M3_screw_diameter, h=part_888_1037_height+12, $fn = draft?8:80);
                cylinder(d=M3_nut_diameter, h=part_888_1037_height-part_888_1037_ag_screw_depth+10, $fn=6);
            }
            
            for (i=[0:4]) translate([-beam_patern/2+(beam_patern/4)*i,0,-1]){
                union() {
                    cylinder(d=M3_screw_diameter, h=part_888_1037_height+12, $fn = draft?8:80);
                    cylinder(d=M3_nut_diameter, h=part_888_1037_height-part_888_1037_ag_screw_depth+10, $fn=6);
                }
            }
        }
    }
}

part_888_1037(false);