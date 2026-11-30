# Analysis: Gauteng nested, trees on (30 Nov 2026)

Run: `run/gauteng/gauteng-local-trees-on-gpu` on workshop server No. 1. Finished with `status: OK`,
36000 s parent and child (11 Feb 2026, child 06:00–10:00 UTC = 08:00–12:00 SAST). See [`../../RUN_LOG.md`](../../RUN_LOG.md).

Notebook: [`Gauteng_experiment_comparison.ipynb`](Gauteng_experiment_comparison.ipynb), copied from
`~/workshop/notebook/` on the VM at 15:33 SAST with outputs. Kernel: SAR Workshop (Python 3.12).

> **Status: preliminary.** Read the caveats before using any number below.

## Settings as saved

```python
CASE = "local-trees-on"
RUN_DIR = "/home/ubuntu/workshop/run/gauteng/gauteng-local-trees-on-gpu"
COMPARE = True
REFERENCE_DIR = "/home/ubuntu/workshop/run/gauteng/gauteng-local-trees-off-gpu-20261125-reference"
FIELD = "utci"
START_HOUR = None   # all 24 common UTCI maps, +0.017 to +3.85 h
END_HOUR = None
SNAPSHOT_HOUR = 1   # nearest saved map: +1.017 h
```

Sections 1–4 were run last with these settings. Sections 5–10 still show output from an **earlier pass**
(trees on alone, `FIELD = "temperature"`, full period); their cells have lower execution counts.

## Figures

| Figure | What it shows | Settings |
|---|---|---|
| [`01`](figures/01-utci-mean-map-on-vs-reference-off.png) | Mean UTCI, reference off / trees on / difference | Compare, UTCI, 24 maps |
| [`02`](figures/02-utci-snapshot-1h-on-vs-reference-off.png) | UTCI at +1 h, same three panels | Compare, UTCI |
| [`03`](figures/03-t2m-area-mean-timeseries-trees-on.png) | Area-mean 2 m air temperature with spread | Trees on alone |
| [`04`](figures/04-temperature-time-height-trees-on.png) | Horizontal-mean temperature: 100 m series, mean profile, time–height | Trees on alone |
| [`05`](figures/05-temperature-xz-section-4h-trees-on.png) | XZ section of temperature at Y = 372.5 m, +4 h | Trees on alone |
| [`06`](figures/06-temperature-distribution-trees-on.png) | Distribution of period-mean temperature | Trees on alone (no threshold set) |

![Mean UTCI comparison](figures/01-utci-mean-map-on-vs-reference-off.png)

## What the output says

**Trees on alone (temperature).**

- 2 m air temperature: area mean falls from about 20 °C to 17.8 °C in the first hour, then rises to about 26 °C by +4 h (12:00 SAST).
  The spread across the domain widens from under 1 °C to about ±2 °C after +2.5 h as the morning surface heating develops.
- The 100 m series and the time–height plot show the mixed layer deepening sharply between +2 and +3 h, with a peak near 22 °C at 100 m around +3 h.
- Saved field ranges over +0 to +4 h: temperature 17.2 to 31.5 °C, wind 0 to 8.9 m/s.
- The XZ section at +4 h shows warm plumes rising from street level to about 60–100 m.

**UTCI, trees on minus reference off.**

- Selected-area mean UTCI 31.05 °C, mean difference **+0.29 °C**.
- Positive differences of 1–2 °C line up with street edges and courtyards, which is where the mapped tree crowns are.
  That pattern fits reduced ventilation under the canopy, but see the caveats: it cannot be quantified from these runs.

## Caveats

1. **Native nested UTCI is not valid for interpretation.** The slides say to recalculate UTCI with actual air temperature
   first; the notebook shows native values for diagnosis only. Treat figures 01 and 02 as a check that output exists, not as a result.
2. **The reference is not a matched trees-off run.** The workshop config README lists *no completed run* for the current
   `local-trees-off` configuration; `gauteng-local-trees-off-gpu-20261125-reference` comes from the organizer and may predate the
   25 Nov configs. Ask the trainer, or compare against a fresh `local-trees-off` run instead.
3. **Mixed notebook state.** Sections 5–10 were not rerun after switching to `COMPARE = True` and UTCI.

## Next

- [ ] Run `local-trees-off` on the current configs and repeat with `REFERENCE_DIR` set to it
- [ ] Compare `FIELD = "wind"` and `"temperature"` for `START_HOUR = 3`, `END_HOUR = 4`, the case-guide question
- [ ] Set `EXPORT_DIR` in Section 9 to save figures and the CSV time series directly
- [ ] Rerun all cells top to bottom before saving the notebook, so every section uses the same settings
