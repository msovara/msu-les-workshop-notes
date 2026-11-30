# MSU LES workshop notes

Personal notes, run log and helper scripts for the MSU LES / SAR workshop
("Capacity Building in Land Surface, Urban Climate and High-Resolution Atmospheric Modelling").

The workshop code, configurations, inputs and slides are **not** copied here. They live in the trainer's repository:

- Workshop: <https://tesla.parallel.ru/ramil.rgk/sar-workshop> (`main`, case guide stamped `7cf69ea`)
- Launch slides: [`doc/manual-launch-slides.md`](https://tesla.parallel.ru/ramil.rgk/sar-workshop/-/blob/main/doc/manual-launch-slides.md)
- Case guide: [`doc/MSU-LES-Workshop-Case-Guide.pdf`](https://tesla.parallel.ru/ramil.rgk/sar-workshop/-/blob/main/doc/MSU-LES-Workshop-Case-Guide.pdf)
- Model: `nse-gabls1-urban-les` revision `af2d629`, branch [`johannesburg-temperature-only-20261109`](https://tesla.parallel.ru/emortikov/nse-gabls1-urban-les/-/tree/johannesburg-temperature-only-20261109)
- Gauteng inputs version: `20261125`

## Contents

| File | What it is |
|---|---|
| [`docs/windows-setup.md`](docs/windows-setup.md) | Connect from Windows (PowerShell): SSH key, `sar-vm` config, Jupyter tunnel |
| [`docs/linux-setup.md`](docs/linux-setup.md) | The same from Linux, written for colleagues |
| [`docs/gauteng-nested.md`](docs/gauteng-nested.md) | Running the Pretoria nested pair (Slides 2, 3, 10, 11, 14) and analysing it |
| [`docs/editing-configs.md`](docs/editing-configs.md) | How to change a model setting safely and launch a variant |
| [`docs/cases.md`](docs/cases.md) | Summary of the five workshop cases from the case guide |
| [`docs/troubleshooting.md`](docs/troubleshooting.md) | Problems hit so far and their fixes |
| [`RUN_LOG.md`](RUN_LOG.md) | Every run launched: case, directory, timings, outcome |
| [`analysis/`](analysis/) | Notebooks with outputs, extracted figures and written notes per run |
| [`scripts/`](scripts/) | Status, ETA and stop helpers to run on the VM |
| [`ssh/config.example`](ssh/config.example) | SSH config entry with placeholders |

## Rule of thumb

Only two kinds of command run on your own computer: `ssh sar-vm` and the Jupyter tunnel (`ssh -N ... -L 8888:...`).
Everything else runs **on the VM**, at the `ubuntu@workshop:~$` prompt.

## Not in this repo

Private keys, Jupyter tokens, VM IP addresses, model inputs and model output (a nested run writes about 17 GB).
Results stay on the VM under `~/workshop/run/`.
