# Shared rules: processor3D is run on every .scad file of one directory.
#
# The including Makefile sets GIT_ROOT, STL_DIR and IMG_DIR (relative to the root of
# the repository), PROCESSOR3D_PARAM and optionally SKIP.
#
#   make                 all files, only the changed ones are rendered
#   make 888_1020        one file
#   make PRINTER=mini    slicing profiles for the given printer
#   make list            files to be processed

PRINTER ?= mini
# Names of files (without .scad) that are not processed by default
SKIP ?=
PROCESSOR3D ?= processor3D
PROCESSOR3D_PARAM ?=
# Printable files do not belong to git
BUILD_DIR ?= build/$(PRINTER)

ALL_PARTS = $(patsubst %.scad, %, $(wildcard *.scad))
PARTS = $(filter-out $(SKIP), $(ALL_PARTS))
PROFILES = $(GIT_ROOT)/slicing/3Dprinter_configs/dist/$(PRINTER)

.PHONY: all list profiles $(ALL_PARTS)

all: $(PARTS)

list:
	@printf '%s\n' $(PARTS)

$(ALL_PARTS): %: %.scad
	$(PROCESSOR3D) \
		--output_folder $(GIT_ROOT) \
		--stl_folder $(STL_DIR) \
		--png_folder $(IMG_DIR) \
		--3mf_folder $(BUILD_DIR)/3mf \
		--gcode_folder $(BUILD_DIR)/gcode \
		--json_folder $(BUILD_DIR)/json \
		--deps_folder dep/$(STL_DIR) \
		--name_prefix TF-G1 \
		$(PROCESSOR3D_PARAM) $<

# The .scad files refer to slicing/<profile>.ini
profiles:
	@test -d $(PROFILES) || { echo "Missing $(PROFILES), run: git submodule update --init slicing/3Dprinter_configs"; exit 1; }
	@rm -f $(GIT_ROOT)/slicing/*.ini
	@cd $(GIT_ROOT)/slicing && ln -s 3Dprinter_configs/dist/$(PRINTER)/*.ini .
