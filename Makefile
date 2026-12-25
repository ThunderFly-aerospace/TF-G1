# make            STL and previews of all parts
# make drawings   STL and previews of the assemblies
# make plates     3MF and gcode for printing into build/
# One part: make -C src 888_1020

.PHONY: parts drawings plates

parts:
	$(MAKE) -C src
	$(MAKE) -C src/blades

drawings:
	$(MAKE) -C src/drawings

plates:
	$(MAKE) -C src/4printing
