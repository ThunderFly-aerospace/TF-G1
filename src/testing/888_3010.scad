include <../../parameters.scad>


part_888_3010_prumer_vnitrni = 9.2;
part_888_3010_prumer = 12.05;
part_888_3010_osazeni_prumer = part_888_3010_prumer + 3;
part_888_3010_osazeni_vyska = 2;
part_888_3010_vyska = 10.1/2;


module part_888_3010(draft = true){
    difference(){
        union(){
            cylinder(h = part_888_3010_osazeni_vyska, d = part_888_3010_osazeni_prumer, $fn = 50);
            translate([0,0,part_888_3010_osazeni_vyska])
                cylinder(h = part_888_3010_vyska, d = part_888_3010_prumer, $fn = 50);
        }
        cylinder(h = 2 * part_888_3010_vyska , d = part_888_3010_prumer_vnitrni, $fn = 50);
    }
}
part_888_3010();