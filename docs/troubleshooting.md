# Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `'&&' is not a valid statement separator` | Bash command typed in Windows PowerShell | `ssh sar-vm` first |
| `profile.ps1 cannot be loaded` | Windows execution policy | Ignore |
| `ls configs`: no such directory | Typo in the slides | The folder is `config` |
| `Permission denied (publickey)` | Trainer has an incomplete key | Resend the full `ssh-ed25519 ...` line |
| Child ETA shows 36 h right after it starts | First-step estimate | Wait a few minutes; it settles |
| Nested run much slower than expected | Two runs sharing the GPU | Run one at a time (about 0.030 s/step alone vs 0.060 s shared) |
| Child log empty | Parent still spinning up (05:00–06:00 UTC) | Normal |
| Status shows NO ACTIVE PROCESS for a run you stopped | Expected | Ignore, or delete the folder |
| `Data allocation: FAILED!` | GPU memory full | Check `nvidia-smi`; a 24 GiB card fits two nested runs, not three |
| `ssh-keyscan` on Windows: `unsupported KEX method` | Old Windows OpenSSH tool | Read the fingerprint with `ssh -v sar-vm` (`Server host key:` line) |

## Stopping a run

Each run is a tmux session named `sar-run-<pid>`. Use [`../scripts/stop_run.sh`](../scripts/stop_run.sh) with the run folder name;
it stops only that run's session and leaves others alone.
