GIT_ROOT = ../..
STL_DIR = STL
IMG_DIR = images
PROCESSOR3D_PARAM = --no_gcode --no_3mf --no_json
# 2D outlines, see the dxf target
SKIP = 666_1038 666_1050_projection 666_1206_projection rotor_blade_quad

include ../../utils/Makefile

# DXF for the milling machine: make dxf
# 666_1038 is drawn by hand, DXF/666_1038.dxf is its source
DXF_FILES = $(patsubst %, DXF/%.dxf, $(filter-out 666_1038, $(SKIP)))
OPENSCAD_BIN ?= openscad

.PHONY: dxf
dxf: $(DXF_FILES)

DXF/%.dxf: %.scad
	$(OPENSCAD_BIN) -o $@ $<
