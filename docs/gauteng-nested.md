# Gauteng nested: Pretoria trees on / trees off

Case guide page 1: *How does tree drag affect street flow during a real summer morning?*

| | |
|---|---|
| Child domain | 740 × 740 × 256 m, central Pretoria (City Hall) |
| Child grid | 148 × 148 × 128 cells, 5 × 5 × 2 m |
| Child run | 11 Feb 2026, 06:00–10:00 UTC (08:00–12:00 SAST), dt 0.03125 s |
| Parent | 128 km Gauteng domain, 1 km spacing, 05:00–10:00 UTC, dt 1 s |
| Coupling | Parent → child boundaries every 60 s, linear interpolation |
| Pair | `local-trees-on` (158 LAI maps, drag) vs `local-trees-off` (`canopy.num = 0`) |

All commands below run on the VM.

## Slide 2: build

The organizer usually pre-builds this. To rebuild:

```bash
cd ~/workshop &&
bash script/build_workshop.sh nested
```

Wait for `Build ready` and `build/gauteng-nested-tempfix/nse-gabls1-urban-les`.

## Slide 3: environment and resources

```bash
cd ~/workshop &&
source script/workshop-env.sh &&
mkdir -p run/moscow run/gauteng &&
nvidia-smi &&
df -h . &&
cat "$GAUTENG_INPUTS/VERSION"
```

Per run: about 8.6 GiB GPU memory and 17 GiB disk.

## Slides 10 and 11: launch

```bash
bash ~/workshop/script/launch_workshop.sh gauteng local-trees-on
bash ~/workshop/script/launch_workshop.sh gauteng local-trees-off
```

Each launch starts a new run. Save the printed **Run directory** and **status command**.
If the default folder exists, the launcher adds a timestamp; to choose a name, add it as a third argument.

### Timing on an RTX 4090 (measured 30 Nov 2026)

| Setup | Child cost per step | Child wall time (4 model hours) |
|---|---|---|
| Two nested runs sharing the GPU | 0.060–0.069 s | 7.5–8.8 h |
| One nested run alone | 0.030 s at first, faster later | about 2 h in practice (1 h 57 min, first 15 min shared) |

The child's ETA overestimates: it showed 36 h just after the child started, about 3.5 h once settled,
and the run actually finished in under 2 h.
The parent's ETA is also misleading because it waits for the child. Use the child's ETA.

Running both runs at once does not save time over running them back to back, so if you want results soon,
run trees-on alone first.

## Slide 14: check a run

```bash
python3 ~/workshop/script/check_run.py gauteng/gauteng-local-trees-on-gpu
```

or, for a compact view of all runs, [`../scripts/eta.sh`](../scripts/eta.sh).

| Status | Meaning |
|---|---|
| RUNNING | Active. Check the latest `time:` line in `child.log` |
| FINISHED (MPI exit 0) | Done. Check `status: OK` and 36000 s for parent and child |
| FAILED / NO ACTIVE PROCESS | Look at `mpi.log` and the model logs |

Signs of a healthy run: `poisson eq.: ok!` with 1–2 iterations, small steady divergence, CFL well below 1.
The child log is empty until the parent reaches 06:00 UTC. `mpi.log` only updates at start and end.

## Analyse

In `notebook/Gauteng_experiment_comparison.ipynb`, one run:

```python
CASE = "local-trees-on"
RUN_DIR = "/home/ubuntu/workshop/run/gauteng/gauteng-local-trees-on-gpu"
COMPARE = False
```

Pair (differences are experiment minus reference, i.e. trees on minus trees off):

```python
CASE = "local-trees-on"
RUN_DIR = "/home/ubuntu/workshop/run/gauteng/gauteng-local-trees-on-gpu"
REFERENCE_DIR = "/home/ubuntu/workshop/run/gauteng/<trees-off run directory>"
COMPARE = True
```

In Section 2 use a late window, `START_HOUR = 3`, `END_HOUR = 4`, and try `FIELD = "wind"`, `"temperature"`, `"utci"`.
Results: `parent/output/`, `child/output/`; 3D means for the last model hour in `child/output/mean-3d/`.

Caveats from the slides:

- Nested UTCI needs recalculating with actual air temperature before interpretation; the notebook shows native values for diagnosis.
- The bundled examples predate the 25 Nov configs and their nested pair shows anomalous heating. Use your own runs.

Case guide task: compare tree effects within the nested pair, then ask whether the street-level pattern matches the idealised standalone pair.
