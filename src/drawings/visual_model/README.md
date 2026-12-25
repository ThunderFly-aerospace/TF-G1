# Vytvoření souboru sestavy TF-G1

Skript `export_assembly.py` vytvoří z `STL/visual_models/TF-G1.blend` jeden soubor s celou sestavou, a to ve formátech GLB (barevný) a STL.

Sestava v `.blend` odpovídá konstrukci z června 2019, včetně kol, vrtule, listů rotoru a směrovek. Současnou konstrukci popisuje `src/lib/assembly.scad`.

## Použití

Je potřeba Blender (vyzkoušeno s 4.2 LTS). Spouští se z kořene repozitáře, poslední parametr je výstupní složka:

```sh
blender -b STL/visual_models/TF-G1.blend --disable-autoexec -P src/drawings/visual_model/export_assembly.py -- build/visual_model
```

| Soubor | Obsah |
|---|---|
| `TF-G1.glb` (asi 5 MB) | Barevná sestava v metrech, vystředěná, osa Y míří nahoru |
| `TF-G1.stl` (asi 10 MB) | Sestava v milimetrech, osa Z míří nahoru |

Vygenerované soubory do gitu nepatří, složka `build/` je ignorovaná. Soubor `.blend` skript nemění.

## Úpravy

- **Velikost souborů:** skript zjednodušuje kola, vrtuli, listy a tělo na počty trojúhelníků v `TARGET_FACES`.
- **Barvy:** jsou v `COLORS`. Kryty, pylon a ocas tvoří v `.blend` jediný objekt, proto se barví podle polohy plochy ve funkci `color()`.
