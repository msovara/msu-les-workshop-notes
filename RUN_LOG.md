# Run log

VM: workshop server No. 1, RTX 4090 24 GiB, 150 GB disk. Times are local (SAST, UTC+2) unless marked;
the VM's clock and logs show MSK (UTC+3).

| Date | Case | Run directory (`run/gauteng/...`) | Started | Outcome | Notes |
|---|---|---|---|---|---|
| 2026-11-30 | First-run test (`standalone-trees-off`, 120 s) | `immers-smoke-20261130-132138-14599` | 12:21 | Finished in about 30 s | Snapshot at +60 s; plotted wind in the notebook |
| 2026-11-30 | `local-trees-on` | `gauteng-local-trees-on-gpu` | 12:54 | Running | Shared the GPU with trees-off for 15 min (child ETA 7.5 h), then alone (ETA about 3.5 h, 0.030 s/step) |
| 2026-11-30 | `local-trees-off` | `gauteng-local-trees-off-gpu` | 12:54 | Stopped at about 06:15 UTC model time | Stopped on purpose so trees-on finishes sooner. Partial output only; rerun later with a new name |

## To do

- [ ] Check trees-on finished: `FINISHED (MPI exit 0)`, `status: OK`, 36000 s parent and child
- [ ] Analyse trees-on alone (`COMPARE = False`)
- [ ] Get a trees-off run: rerun `bash ~/workshop/script/launch_workshop.sh gauteng local-trees-off trees-off-rerun`,
      or ask the trainer whether `gauteng-local-trees-off-gpu-20261125-reference` matches the current config
- [ ] Compare trees on minus trees off, hours 3–4, wind and temperature

## Template

| Date | Case | Run directory | Started | Outcome | Notes |
|---|---|---|---|---|---|
| | | | | | Config diff, ETA, GPU memory, problems |
