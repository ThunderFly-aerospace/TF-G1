GIT_ROOT = ../..
STL_DIR = STL/drawings
IMG_DIR = images/drawings
PROCESSOR3D_PARAM = --no_stl --no_gcode --no_3mf --no_json
# Images only, STL of the whole aircraft has over 100 MB
# Obsolete, they use parts or assembly flags that were removed; tail is empty
SKIP = 666_2000 666_2300 888_1007 888_1101 888_2101 888_2102 hull_overview Payload_box \
       assembly_head_bearinghouse assembly_printed_head_move assembly_printed_head_pulley_rotor tail

include ../../utils/Makefile
