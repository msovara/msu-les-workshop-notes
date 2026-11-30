# Run log

VM: workshop server No. 1, RTX 4090 24 GiB, 150 GB disk. Times are local (SAST, UTC+2) unless marked;
the VM's clock and logs show MSK (UTC+3).

| Date | Case | Run directory (`run/gauteng/...`) | Started | Outcome | Notes |
|---|---|---|---|---|---|
| 2026-11-30 | First-run test (`standalone-trees-off`, 120 s) | `immers-smoke-20261130-132138-14599` | 12:21 | Finished in about 30 s | Snapshot at +60 s; plotted wind in the notebook |
| 2026-11-30 | `local-trees-on` | `gauteng-local-trees-on-gpu` | 12:54 | Finished 14:52, `status: OK`, 36000 s parent and child, MPI exit 0 | Total 1 h 57 min (parent 1:55:15, child 1:57:20). Shared the GPU with trees-off for the first 15 min, then alone. The 3.5 h ETA overestimated |
| 2026-11-30 | `local-trees-off` | `gauteng-local-trees-off-gpu` | 12:54 | Stopped at about 06:15 UTC model time | Stopped on purpose so trees-on finishes sooner. Partial output only; rerun later with a new name |
| 2026-11-30 | `local-trees-off` | `trees-off-rerun` | 15:50 | Running | Matched trees-off for the trees-on comparison, current configs, GPU to itself. Expected about 2 h |

## To do

- [x] Check trees-on finished: `FINISHED (MPI exit 0)`, `status: OK`, 36000 s parent and child
- [x] Analyse trees-on alone (`COMPARE = False`): see [`analysis/gauteng-local-trees-on/`](analysis/gauteng-local-trees-on/README.md)
- [x] First comparison against the organizer reference (UTCI, preliminary; reference may not match current configs)
- [x] Get a trees-off run (launched `trees-off-rerun` 15:50): rerun `bash ~/workshop/script/launch_workshop.sh gauteng local-trees-off trees-off-rerun`,
      or ask the trainer whether `gauteng-local-trees-off-gpu-20261125-reference` matches the current config
- [ ] Compare trees on minus trees off, hours 3–4, wind and temperature

## Template

| Date | Case | Run directory | Started | Outcome | Notes |
|---|---|---|---|---|---|
| | | | | | Config diff, ETA, GPU memory, problems |
