# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Mechanical design of the ThunderFly TF-G1 UAV autogyro: parametric OpenSCAD parts, mostly 3D-printed, some milled. Comments, commit messages and issues are largely in Czech.

`improved_suspension` is the default branch and holds the current design. `master` stopped in 2019 and keeps the older car-roof variant; the two have diverged heavily, so do not merge `master` in. The FlightGear model lives in a separate repository, `ThunderFly-aerospace/FlightGear-TF-G1`.

## Build

```sh
git submodule update --init src/lib/stdlib   # required, many parts depend on it
make default                                 # AMF (and STL) for src/*.scad, slow
make images                                  # PNG previews, rendered from the AMF files
make gcode                                   # slices AMF with the bundled Slic3r AppImage (Git LFS)
make AMF/888_1020.amf                        # a single part

# Fast check that a file evaluates, without rendering or touching tracked files
openscad -o /tmp/check.csg src/888_1020.scad
```

The pipeline is `.scad` → AMF → PNG and gcode; STL is converted from AMF by the external `amf-to-stl` command. There is no test suite or linter; `src/testing/` holds physical test pieces.

- The rules are in `utils/Makefile`, included by the Makefiles in the root, `src/`, `src/4printing`, `src/blades`, `src/drawings` and `src/testing`. `src/milling`, `src/manufacturing_helpers`, its `4printing` and `src/drawings/visual_model` still have older standalone Makefiles that write STL directly.
- A failed render does not fail `make`: it only prints "Chyba v renderovani". Read the output.
- Make tracks only the target's own `.scad`. After changing `parameters.scad` or a file used by another part, force dependents with `make -B <target>`.
- `AMF/`, `STL/`, `images/` and `gcode/` are committed outputs (about 2 GB). `make clean` deletes tracked STL and PNG files.
- Slicing profiles are `slicing/*.ini`; the `cfg` file in a slicing directory maps part names to a profile. For flight safety the project distributes its own gcode, so do not treat it as disposable.

## Architecture

- **`parameters.scad`** (root) is included by nearly every part and holds shared dimensions. It `use`s `src/lib/vector.scad`.
- **Parts** are `src/NNN_NNNN.scad`, named by part number. A file usually defines a module of the same name and also calls it at top level, so it renders alone; other files import modules with `use`.
- **`draft`** selects coarse or fine `$fn`. Builds through `utils/Makefile` pass `-D "draft = false"`.
- **`src/4printing/`** has print plates that orient and split parts for printing. Geometry changes belong in the part, not the plate.
- **`src/lib/assembly.scad`** is the whole-aircraft assembly. `src/drawings/assembly_*.scad` include it and switch subsystems and materials on with boolean flags.
- **`src/blades/`** has the printed rotor blade, built on `src/lib/blade.scad`.
- **`src/lib/stdlib`** is the `Openscad_stdlib` submodule, shared with other ThunderFly projects. `naca4.scad` lives there (`lib/stdlib/naca4.scad`), not in `src/lib/`. The pinned commit is from 2019; updating it can change geometry.

Legacy assemblies `src/drawings/{666_2000,888_1007,888_2101,888_2102,hull_overview,Payload_box}.scad`, `visual_model/`, `flightgear/` and some manufacturing helpers reference parts that were deleted. OpenSCAD only warns and omits missing modules, so check warnings, not the exit code.
