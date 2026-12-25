// Kryt pylonu rotorove hlavy. #258
//
// Zuzuje se smerem k rotorove hlave podle trojice trubek pylonu. Sklada se z predniho a zadniho dilu, takze jde
// nasadit bez rozebirani pylonu: dily se k sobe prisunou zepredu a zezadu a sesroubuji se ctyrmi srouby M3x16
// z boku. Objimky pritom sevrou predni trubky. Ty se smerem nahoru sbihaji, takze kryt drzi i ve svislem smeru.
//
// Snimac rychlosti TFPITOT01 v krytu neni, je nalepeny vpredu v hornim dilu rotorove hlavy 888_1029. Lezi nad
// hornim okrajem krytu, kabel vede vnitrkem krytu do trupu.
//
// Pocatek je v nabezne hrane u limce, vyska z se meri od osy trupu stejne jako v sestave.

include <../parameters.scad>
use <./lib/stdlib/naca4.scad>
use <888_1000.scad>

draft = $preview;

split_offset = 16;          // delici rovina je za osou prednich trubek
lap_length = 8;             // preplatovani predniho dilu pres zadni
lap_thickness = 1.2;
lap_gap = 0.2;
rib_width = 4;
rib_height = 2*hull_wall_thickness;
collar_clearance = 0.5;     // vule pred nabeznou hranou limce
clamp_height = 12;
clamp_screw_offset = 10.5;  // sroub za osou predni trubky
clamp_depth = 9;            // objimka presahuje osu trubky smerem dovnitr

// poloha os trubek ve vysce z, odpovida pipe_front() a pipe_rear() v sestave
pylon_axis_x = beam_patern*8.2 - cover_pilon_position;
function front_pipe(z) = let(k = z/height_of_vertical_tube)
    [pylon_axis_x - pilon_pipe_base_front_x*(1 - k) - pilon_pipe_head_front_x*k,
     pilon_pipe_base_front_y*(1 - k) + pilon_pipe_head_front_y*k];

module pylon_cover_section(top, inset, draft)
    offset(delta = -inset)
        translate([top ? cover_pilon_top_x : -collar_clearance, 0])
            polygon(airfoil_data(naca = top ? cover_pilon_top_naca : cover_pilon_naca,
                                 L = top ? cover_pilon_top_length : cover_pilon_length + collar_clearance, N = draft ? 50 : 150));

// teleso krytu, zmensene o inset
module pylon_cover_body(inset = 0, draft = false){
    linear_extrude(cover_pilon_collar_z)
        pylon_cover_section(false, inset, draft);
    hull(){
        translate([0, 0, cover_pilon_collar_z - 0.01])
            linear_extrude(0.01) pylon_cover_section(false, inset, draft);
        translate([0, 0, cover_pilon_top_z - 0.01])
            linear_extrude(0.01) pylon_cover_section(true, inset, draft);
    }
}

// trubky pylonu zvetsene o clearance, sweep je draha trubek pri nasazovani dilu
module pylon_cover_pipes(clearance, sweep = 0, draft = false){
    ends = [[each front_pipe(0), 0], [each front_pipe(height_of_vertical_tube), height_of_vertical_tube]];
    rear = [[pylon_axis_x - pilon_pipe_base_rear_x, 0, pilon_pipe_base_rear_z],
            [pylon_axis_x + pilon_pipe_head_rear_x, 0, height_of_vertical_tube]];
    for (e = [ends, [for (p = ends) [p[0], -p[1], p[2]]], rear])
        hull()
            for (p = e, s = [0, sweep])
                translate(p + [s, 0, 0])
                    cylinder(d = pilon_pipe_diameter + 2*clearance, h = 0.01, $fn = draft ? 16 : 60);
}

// prostor mezi rovinami rovnobeznymi s prednimi trubkami, x se meri od jejich osy
module along_front_pipes(x1, x2, z1 = 0, z2 = cover_pilon_top_z)
    hull()
        for (z = [z1, z2 - 0.01])
            translate([front_pipe(z)[0] + x1, -hull_y_size/2, z])
                cube([x2 - x1, hull_y_size, 0.01]);

// blok u leve i prave steny, nahore zkoseny, protoze se kryt tiskne vzhuru nohama
module wall_block(y, z, height)
    for (side = [-1, 1]) scale([1, side, 1])
        hull(){
            translate([0, y, z - height/2]) cube([cover_pilon_length, hull_y_size/2 - y, height]);
            translate([0, hull_y_size/2 - 0.01, z + height/2]) cube([cover_pilon_length, 0.01, hull_y_size/2 - y]);
        }

module clamp_blocks()
    for (z = cover_pilon_clamp_z)
        wall_block(front_pipe(z)[1] - clamp_depth, z, clamp_height);

module clamp_screws(draft)
    for (z = cover_pilon_clamp_z, side = [-1, 1]){
        face = front_pipe(z)[1] - clamp_depth;
        translate([front_pipe(z)[0] + clamp_screw_offset, side*face, z])
            rotate([-side*90, 0, 0]){
                translate([0, 0, -1]) cylinder(d = M3_screw_diameter, h = hull_y_size, $fn = draft ? 10 : 40);
                translate([0, 0, -1]) cylinder(d = M3_nut_diameter, h = M3_nut_height + 1.5, $fn = 6);
            }
    }

// dutina presahuje horni i dolni hranu krytu
module pylon_cover_cavity(inset, draft){
    pylon_cover_body(inset, draft);
    translate([0, 0, cover_pilon_top_z - 0.02]) linear_extrude(1) pylon_cover_section(true, inset, draft);
    translate([0, 0, -1]) linear_extrude(2) pylon_cover_section(false, inset, draft);
}

module pylon_cover_skin(draft)
    difference(){
        pylon_cover_body(0, draft);
        pylon_cover_cavity(hull_wall_thickness, draft);
    }

module pylon_cover_top_rib(draft)
    intersection(){
        difference(){
            pylon_cover_body(hull_wall_thickness/2, draft);
            pylon_cover_cavity(hull_wall_thickness + rib_width, draft);
        }
        translate([-10, -hull_y_size/2, cover_pilon_top_z - rib_height])
            cube([cover_pilon_length + 20, hull_y_size, 10]);
    }

module part_888_1024_front(draft = false)
    difference(){
        union(){
            intersection(){
                union(){
                    pylon_cover_skin(draft);
                    difference(){
                        pylon_cover_top_rib(draft);
                        pylon_cover_pipes(1, 60, draft);
                    }
                }
                along_front_pipes(-cover_pilon_length, split_offset);
            }
            intersection(){
                pylon_cover_body(hull_wall_thickness/2, draft);
                clamp_blocks();
                along_front_pipes(-clamp_depth, -0.15);
            }
        }
        pylon_cover_pipes(0.2, 0, draft);
        clamp_screws(draft);
        translate([-cover_pilon_position, 0, 0.3]) rotate([90, 0, 0]) drop(draft);
    }

module part_888_1024_rear(draft = false)
    difference(){
        union(){
            intersection(){
                union(){
                    pylon_cover_skin(draft);
                    difference(){
                        pylon_cover_top_rib(draft);
                        pylon_cover_pipes(1, -60, draft);
                    }
                }
                along_front_pipes(split_offset + lap_gap, cover_pilon_length);
            }
            // preplatovani a objimky uvnitr predniho dilu
            intersection(){
                pylon_cover_body(hull_wall_thickness + lap_gap, draft);
                union(){
                    difference(){
                        along_front_pipes(split_offset - lap_length, split_offset + lap_length, cover_pilon_collar_z + 1,
                                          cover_pilon_top_z - rib_height - lap_gap);
                        pylon_cover_body(hull_wall_thickness + lap_gap + lap_thickness, draft);
                    }
                    intersection(){
                        clamp_blocks();
                        along_front_pipes(0.15, split_offset + lap_length);
                    }
                }
            }
            // spojeni se stenou zadniho dilu
            intersection(){
                pylon_cover_body(hull_wall_thickness/2, draft);
                along_front_pipes(split_offset + lap_gap, split_offset + lap_length, cover_pilon_collar_z + 1);
                union(){
                    difference(){
                        pylon_cover_body(0, draft);
                        pylon_cover_body(hull_wall_thickness + lap_gap + lap_thickness, draft);
                    }
                    intersection(){
                        clamp_blocks();
                        along_front_pipes(0.15, split_offset + lap_length);
                    }
                }
            }
        }
        pylon_cover_pipes(0.2, 0, draft);
        clamp_screws(draft);
        translate([-cover_pilon_position, 0, 0.3]) rotate([90, 0, 0]) drop(draft);
    }

module part_888_1024(draft = false){
    part_888_1024_front(draft);
    part_888_1024_rear(draft);
}

part_888_1024(draft);
