# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Mechanical design of the ThunderFly TF-G1 UAV autogyro: parametric OpenSCAD parts, mostly 3D-printed, some milled. Comments, commit messages and issues are largely in Czech.

`improved_suspension` is the default branch and holds the current design. `master` stopped in 2019 and keeps the older car-roof variant; the two have diverged heavily, so do not merge `master` in. The FlightGear model lives in a separate repository, `ThunderFly-aerospace/FlightGear-TF-G1`.

## Build

```sh
git submodule update --init src/lib/stdlib slicing/3Dprinter_configs

make -C src 888_1020                          # one part: STL/888_1020.stl, images/888_1020.png
make                                          # all parts and blades
make drawings                                 # assemblies
make plates PRINTER=mini                      # 3MF and gcode of print plates into build/mini/ (ignored by git)
make -C src/milling dxf                       # outlines for milling
```

Everything is rendered by `processor3D`, a private ThunderFly tool installed from its `master` branch. `utils/Makefile` runs it on every `.scad` of one directory; the directory's Makefile only sets output folders, options and `SKIP`. A failed part fails `make`; use `make -k -j4` to build the rest. Unchanged parts are skipped by the dependency files in `dep/`; drawings have none, so they are always rendered.

`OPENSCAD_BIN` and `SLIC3R_BIN` select OpenSCAD and PrusaSlicer. OpenSCAD should be the ThunderFly fork (`ThunderFly-aerospace/openscad`), whose `scripts/openscad-headless.sh` works without a desktop. Do not judge results by the distribution's 2021.01 version.

```sh
# Check that a file evaluates, without touching tracked files. Read the warnings, the exit code is 0 even
# when a library or module is missing.
$OPENSCAD_BIN -o /tmp/check.stl src/888_1020.scad 2>&1 | grep -E 'WARN|ERROR|DEPRECATED'
```

To look at a model from several angles, render all images in one run, so that the geometry is computed only once. Do not repeat `-o x.png --camera ...`. Needs the fork from 2026-12-25 or newer:

```sh
# writes /tmp/view_top.png, _front, _right and _iso; -o and --camera have no effect here, set variables with -D
<fork>/scripts/openscad-headless.sh src/drawings/assembly_all.scad --export-cameras /tmp/view --standard-views --imgsize 1000,800
```

For close-ups put `camera()` markers into a temporary file that includes the model, see "Many images from one evaluation" in the fork's README. The aircraft's nose points to -X, so `front` shows its side and `right` its tail.

- `//@` comments in `src/4printing/` are processor3D directives (slicing profile and parameters), not ordinary comments. They keep the perimeters, infill and solid layers of the original Slic3r profiles; the rest comes from the printer's `default.ini`.
- `//@set_views(top, front, right)` in a `.scad` saves more images from one rendering, e.g. `images/drawings/assembly_all_front.png`.
- `slicing/*.ini` are links created by `make plates`. Edit profiles in the submodule.
- The printed blades (`src/blades/`) have no profile for PrusaSlicer yet, so `make` creates only STL and PNG. Their tuned Slic3r profiles are in `slicing/blades/`.
- The gcode and AMF of the previous pipeline were deleted; commit `703be74` is the last one that has them in `gcode/` and `AMF/`. New gcode has not been verified by printing or flight, so do not present newly sliced files as ready for flight.
- `STL/` and `images/` are committed. Assemblies import `STL/`, so re-render a part before checking it in an assembly. `make drawings` creates only images; the files in `STL/drawings/` are from 2019.
- Print plates 1028 reinforce the surroundings of screws by a slicer modifier: a module named in `//@set_modificator()`, not called in the file. Calling it would print it as solid material.
- Known harmless warnings: `unexpected argument "draft"` or `"left"` in some print plates and `rotate(a=nan)` in `lib/vector.scad`.
- There is no test suite; `src/testing/` holds physical test pieces.

## Architecture

- **`parameters.scad`** (root) is included by nearly every part and holds shared dimensions. It `use`s `src/lib/vector.scad`.
- **Parts** are `src/NNN_NNNN.scad`, named by part number. A file usually defines a module `part_NNN_NNNN` and also calls it at top level, so it renders alone; other files import modules with `use`.
- **Identifiers** must not start with a digit, OpenSCAD reports that as deprecated: `part_888_1025()`, `part_888_2017_pipe_bottom`, `bearing_608_thickness`.
- **Openings in the lower cover** are the paths of the undercarriage parts when the cover is taken off downwards, see `cover_chassis_openings()` in `src/888_1025.scad`. After moving the undercarriage check that the cover still comes off.
- **Hull shape** comes from `drop_inset()` in `src/888_1000.scad`. Make cavities, hems and clearances by its inset, which stays in the coordinates of the hull. Do not use `resize()`, the wall would not be uniform.
- **Pylon cover** `888_1024` and the collar of the upper cover `888_1025` share one shape, `pylon_cover_section()` in `src/888_1024.scad`, whose width follows the pylon pipes. It has a front and a rear part to be mounted on a finished pylon. The airspeed sensor TFPITOT01 is not in the cover, it is glued to the front of the rotor head part `888_1029`.
- **Tail** is driven by `tail_airfoils_angle`: bevels, seat of the fin, screw holes and pipe distance. The pipe distance also places the battery holders. The top edge of the fin follows the rotor, and `src/666_1028.scad` asserts that the rotor does not touch the tail at `rotor_head_max_tilt` (25 degrees in total, rotor flapping 50 mm at the blade tip).
- **`draft`** selects coarse or fine `$fn`. At top level use `draft = $preview;`, so that STL and 3MF exports are always fine. `draft = true;` would produce coarse parts. A `.csg` export counts as a preview. Set `$fn`, `$fa` and `$fs` inside the module: the fork ignores top-level values of a file loaded with `use`, so a print plate would be coarser than the part.
- **`src/4printing/`** has print plates that orient and split parts for printing. Geometry changes belong in the part, not the plate.
- **`src/lib/assembly.scad`** is the whole-aircraft assembly. `src/drawings/assembly_*.scad` include it and switch subsystems and materials on with boolean flags.
- **`src/blades/`** has the printed rotor blade, built on `src/lib/blade.scad`.
- **`src/lib/stdlib`** is the `Openscad_stdlib` submodule, shared with other ThunderFly projects. `naca4.scad` lives there (`lib/stdlib/naca4.scad`), not in `src/lib/`. After updating the submodule compare the geometry of the parts that use it.

`STL/visual_models/TF-G1.blend` is a complete assembly of the 2019 design. `src/drawings/visual_model/export_assembly.py` exports it to GLB and STL, see the README there; do not commit the generated files.

Obsolete files that use removed parts are kept but left out of the build by `SKIP` in the Makefiles. `src/drawings/flightgear/` and `visual_model/` are partly affected too.
