GIT_ROOT = ../..
STL_DIR = STL/4printing
IMG_DIR = images/4printing
PROCESSOR3D_PARAM = --no_stl
# Too long or too high for the bed of MINI; 888_2017 contains both of its sides
SKIP = print_plate_1024B print_plate_888_1031_pipeA print_plate_888_2017_left print_plate_888_2017_right

include ../../utils/Makefile

$(ALL_PARTS): | profiles
