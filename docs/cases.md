# The five workshop cases

Summarised from the MSU LES Workshop Case Guide. Each case is a pair that changes one thing.

| Case | Question | Pair | Build | Length |
|---|---|---|---|---|
| Pretoria standalone | How does a tree canopy change street ventilation under a controlled wind? | `standalone-trees-on/off` | `standalone` | 4 elapsed h |
| Pretoria nested | How does tree drag affect street flow during a real summer morning? | `local-trees-on/off` | `nested` | 4 h child, 5 h parent |
| Gauteng regional | How does the urban surface and canopy alter the regional weather response? | `regional-city-on/off` | `regional` | 96 h |
| Moscow local | How do trees and shrubs affect ventilation as the neighbourhood warms after dawn? | `moscow local-trees-on/off` | `regional` | 12 h child, 167 h parent |
| Moscow regional | How does the urban canopy scheme affect weather over the same mapped city? | `moscow regional-city-on/off` | `regional` | 167 h |

## Pretoria standalone

740 × 740 × 256 m, 5 × 5 × 2 m. Periodic sides. Constant wind 5.02 m/s from just west of north,
ground heating 0.05 and roofs 0.10 K m/s, walls adiabatic. No radiation, soil or humidity.
Task: compare wind in a sheltered street and an open street over the same late hour.

## Pretoria nested

Same block, driven by the 128 km Gauteng parent with ERA5. Child 08:00–12:00 SAST on 11 Feb 2026;
air warms about 22 → 30 °C, 10 m wind turns NNE → NNW. See [`gauteng-nested.md`](gauteng-nested.md).

## Gauteng regional

128 × 128 km, 1 km spacing, 8–12 Feb 2026. City-off replaces 2,085 urban cells with tall grass **and**
disables canopy drag, so differences are the combined response.

## Moscow local

About 559 × 273 × 384 m at about 4 m spacing, 1 Aug 2022 00:00–12:00 UTC. Both children share the canopy-on parent.
Task: compare an open area with a tree-lined courtyard; check whether the domain mean hides opposite local responses.

## Moscow regional

64³ grid at about 2.7 km, 1–7 Aug 2022. City-off disables only the canopy scheme; urban land stays on the surface map.
Task: which areas respond most when the canopy is disabled?
