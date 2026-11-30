# Editing a model configuration

You only need this to try your own variant. The supplied on/off pairs need no edits.

## Where configs live

`~/workshop/config/<region>/<case>/` on the VM:

| Case type | Files |
|---|---|
| Gauteng standalone | `config.txt` |
| Nested (`local-*`) | `parent.txt`, `child.txt` |
| Regional | `parent.txt` |

`launch_workshop.sh` copies these into a new `run/` folder at launch. Edit **before** launching;
each run keeps its own copy, so later edits do not affect runs already started.

## Steps (example: halve tree drag in the standalone case)

```bash
cd ~/workshop/config/gauteng/standalone-trees-on
cp -n config.txt config.txt.orig       # backup, never overwrites an existing one
nano config.txt                        # Ctrl+W, search "Cd =", change 0.15 to 0.075, keep the ;
                                       # Ctrl+O, Enter to save; Ctrl+X to exit
diff config.txt.orig config.txt        # should show only your line
bash ~/workshop/script/launch_workshop.sh gauteng standalone-trees-on cd-half
grep -n "Cd =" ~/workshop/run/gauteng/cd-half/config.txt   # confirm the run picked it up
cp config.txt.orig config.txt          # restore for later standard runs
```

Keep the `diff` output in [`../RUN_LOG.md`](../RUN_LOG.md) next to the run.

## Settings that are safe to change (standalone `config.txt`)

| What | Block → setting | Supplied |
|---|---|---|
| Run length | `time` → `end` | `14400` s |
| Tree drag | `canopy` → `Cd` | `0.15` |
| Ground heating | `surface` → `sensible_hflux` | `-0.05` |
| Roof heating | `buildings` → `roof` → `sensible_hflux` | `-0.10` |

Notes:

- Negative heat flux heats the air (`-0.10` is stronger than `-0.05`).
- Wind is set in three places that must agree: `geo_wind`, `external_pressure_grad`, `initial_conditions` U/V.
- Do not edit `mpi_setup`; the launcher sets it to one rank for GPU runs.
- Leave `dt` alone; a larger step can make the run unstable.
