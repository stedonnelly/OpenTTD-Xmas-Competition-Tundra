# Xmas Competition - Tundra

An OpenTTD NewGRF for a Good-Presents-versus-Bad-Presents competition, set on the frozen tundra.

This is a tundra port of [Xmas Competition](https://github.com/GerrardGB/OpenTTD-Xmas-Competition) by GerrardGB, which is for temperate maps. See [Credits](#credits-and-licence).

**This set requires the Sub-Arctic climate.** It refuses to load on any other map with a fatal error, because every industry in it is placed by writing an appearance probability for whichever landscape is active when the GRF loads.

## The chains

### Good presents (GP):

```mermaid
flowchart LR
    BF([Battery Farm]) -- Batteries --> TF[Toy Factory]
    PF([Plastic Fountain]) -- Plastic --> TF
    TF -- Toys --> GPF[Good Presents Factory]
    CW([Cola Wells]) -- Cola --> GPF
    TQ([Toffee Quarry]) -- Toffee --> GPF
    GPF -- Good Presents --> DO{{Presents Drop-off Point}}
```

### Bad presents (BP):

```mermaid
flowchart LR
    TuF([Turd Farm]) -- Turds --> GF[Glitter Factory]
    PF([Plastic Fountain]) -- Plastic --> GF
    GF -- Glittered turds --> BPF[Bad Presents Factory]
    CM([Coal Mine]) -- Coal --> BPF
    OW([Oil Wells]) -- Oil --> BPF
    BPF -- Bad Presents --> DO{{Presents Drop-off Point}}
```

Both chains together, showing the Plastic Fountain and Drop-off:

```mermaid
flowchart LR
    subgraph good [Good presents]
        BF([Battery Farm]) -- Batteries --> TF[Toy Factory]
        TF -- Toys --> GPF[Good Presents Factory]
        CW([Cola Wells]) -- Cola --> GPF
        TQ([Toffee Quarry]) -- Toffee --> GPF
    end
    subgraph bad [Bad presents]
        TuF([Turd Farm]) -- Turds --> GF[Glitter Factory]
        GF -- Glittered turds --> BPF[Bad Presents Factory]
        CM([Coal Mine]) -- Coal --> BPF
        OW([Oil Wells]) -- Oil --> BPF
    end
    PF([Plastic Fountain]) -- Plastic --> TF
    PF -- Plastic --> GF
    GPF -- Good Presents --> DO{{Presents Drop-off Point}}
    BPF -- Bad Presents --> DO
```

Rounded boxes are raw industries, square boxes are processing industries, and the hexagon is the town-only Drop-off. Chains are both fed by plastic. The Presents Drop-off only appears in towns with a population above 1200 (I might change this if it's annoying).

## Settings

**Towns above the snow line need Food** (NewGRF settings, off by default):

- **Off:** there is no Food chain, towns grow without Food like on a temperate map.
- **On:** the normal Farm → Food Processing Plant → Food chain is kept alongside. Towns above the snow line only grow while Food is delivered. The Turd Farm becomes its own industry that looks like a Farm, with a brown dot on the minimap to tell them apart.

  ```mermaid
  flowchart LR
      F([Farm]) -- Wheat --> FPP[Food Processing Plant]
      F -- Livestock --> FPP
      FPP -- Food --> T{{Towns above the snow line}}
  ```

**Farms can be built on snow** (off by default, when towns need Food): normally tundra Farms are only built well below the snow line, so a heavily snowed map can have no Farms, and the game warns you. Turn this on to allow Farms anywhere. Farms above the snow line get no fields, but produce as normal. (Wanna change it?)

**Compact industries for hilly maps** (on by default): the Plastic Fountain, Toffee Quarry, Cola Wells and Toy Factory are drawn as Sub-Arctic buildings that are much bigger than the toyland originals. An industry needs its whole footprint plus a border flattened when the map is generated. With this on they use smaller pieces of those buildings, close to the original sizes, so they fit on hilly ground far more often.

**Original toyland buildings** (off by default): every industry uses the building the original mod used. The Battery Farm, Plastic Fountain, Cola Wells, Toffee Quarry and Toy Factory revert to their toyland buildings. The Bad Presents Factory goes back to the temperate Factory. Toyland buildings have no snow sprites (sadge, could mod I guess). Compact industries has no effect while this is on.

### Recommended game settings for hilly maps

- **Flat area around industries:** 0 (default 1). Halves the land a 4×4 industry needs flattened.
- **Allow multiple similar industries per town:** on. Otherwise each town can only hold one of each industry, which starves areas with few towns.
- **Manual primary industry construction method:** As other industries, so players can fund raw industries.
- **No. of industries:** High, and **Variety distribution:** High, for flat plains between the mountains.

## Companion game script

Scores are tracked by [Cargo Tracker - Xmas](https://github.com/GerrardGB/OpenTTD-cargo-tracker-xmas), a separate GameScript.

## Building/COmpiling

```sh
python -m pip install nml
nmlc --grf xmas-competition-tundra.grf grf-main.nml
```

Then copy the `.grf` into your OpenTTD `newgrf` folder (on Windows that is `Documents/OpenTTD/newgrf`).

There is also a `Makefile` for anyone who has `make` available — `make` builds and `make install` copies the result, with `INSTALL_DIR=...` to override location.

## Credits and licence

- **Original set:** [Xmas Competition](https://github.com/GerrardGB/OpenTTD-Xmas-Competition) by GerrardGB: the cargoes, chains, cargo icons and industry definitions this port is built from. It is also on BaNaNaS as *Xmas Competition*.
- **Tundra port:** Shaun Donnelly. The industries are moved onto sub-arctic hosts, and there are optional Food, Farms on snow and compact layout settings.
- **Cargo Tracker - Xmas** game script: GerrardGB.


Licensed under the GNU General Public License v2, the same as the original. See [LICENSE](LICENSE).
