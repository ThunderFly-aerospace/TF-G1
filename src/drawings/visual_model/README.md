# Model TF-G1 pro web

Stránka https://www.thunderfly.cz/tf-g1.html ukazuje podobu TF-G1 z roku 2019. Od současné konstrukce v `src/lib/assembly.scad` se výrazně liší a je to tak záměrně, aby model odpovídal ostatní grafice na webu.

## Zdroj

Jediný kompletní model této podoby je `STL/visual_models/TF-G1.blend` (červen 2019). Obsahuje i kola, vrtuli, listy rotoru a směrovky.

`STL/drawings/666_2000.stl` úplný není v žádné větvi ani v historii. Verzi ve větvi `master` chybí kola, listy rotoru a směrovky.

## Vygenerování

Je potřeba Blender (vyzkoušeno s 4.2 LTS). Spouští se z kořene repozitáře:

```sh
blender -b STL/visual_models/TF-G1.blend --disable-autoexec -P src/drawings/visual_model/export_web.py -- build/web
```

| Soubor | Použití |
|---|---|
| `build/web/TF-G1_web.glb` (asi 5 MB) | Otáčecí model na webu, náhrada za `models/tf-g1.glb`. V metrech, obarvený podle obrázků na webu. |
| `build/web/TF-G1_web.stl` (asi 10 MB) | Model ke stažení, v milimetrech. |

Vygenerované soubory do gitu nepatří, složka `build/` je ignorovaná.

## Co skript dělá

- Zjednoduší kola, vrtuli, listy a tělo. Počty trojúhelníků jsou v `TARGET_FACES`; menší hodnoty zmenší soubory.
- Obarví plochy podle polohy, protože kryty, pylon a ocas jsou v `.blend` jediný objekt. Barvy jsou v `COLORS`, pravidla ve funkci `color()`.
- Spojí vše do jednoho objektu a pro GLB ho vystředí. Orientace je stejná jako u dosavadního modelu na webu.

Nápis THUNDERFLY v modelu není a motorek prerotátoru je jen hladký válec. S listy je model širší, takže přiblížení může být potřeba upravit parametrem `camera-orbit` prvku `model-viewer`.
