# Connecting from Windows

All commands in this file run in **PowerShell on your own computer**.

## 1. Check OpenSSH

```powershell
Get-Command ssh, ssh-keygen
```

If either is missing, add **OpenSSH Client** under **Settings → Optional features** and reopen PowerShell.

## 2. SSH key

Use an existing key if you have one:

```powershell
Get-Content "$HOME\.ssh\id_ed25519.pub"
```

Otherwise create one with `ssh-keygen -t ed25519` (press Enter for the default location).

Send the trainer the **whole** line that starts with `ssh-ed25519`. Never send `id_ed25519` without `.pub`; that is the private key.

## 3. SSH config

```powershell
New-Item -ItemType Directory -Force "$HOME\.ssh" | Out-Null
if (-not (Test-Path "$HOME\.ssh\config")) { New-Item -ItemType File "$HOME\.ssh\config" | Out-Null }
notepad "$HOME\.ssh\config"
```

Paste the entry from [`../ssh/config.example`](../ssh/config.example) at the top, put in the IP the trainer sent, and save.

Check it:

```powershell
ssh -G sar-vm | Select-String "^(hostname|user|port|identityfile) "
```

## 4. Connect

```powershell
ssh sar-vm
```

On first connection, compare the fingerprint with the one from the trainer before typing `yes`.
The prompt changes to `ubuntu@workshop:~$`. From here on, commands are Bash on the VM.

## 5. JupyterLab tunnel

On the VM, get the token:

```bash
source "$HOME/.conda/etc/profile.d/conda.sh" && conda activate base && jupyter server list
```

In a **new** PowerShell window on your computer:

```powershell
ssh -N -o ExitOnForwardFailure=yes -L 127.0.0.1:8888:127.0.0.1:8890 sar-vm
```

Leave it open (it prints nothing), browse to <http://127.0.0.1:8888/lab> and paste the token.
If port 8888 is taken, use 8889 in both the command and the browser.

## Windows gotchas

- `The token '&&' is not a valid statement separator`: you pasted a VM (Bash) command into PowerShell. Run `ssh sar-vm` first.
- `profile.ps1 cannot be loaded because running scripts is disabled`: harmless for this workshop.
- Typing `bash ...` in PowerShell may start WSL on your laptop. Press Ctrl+C and connect to the VM instead.
- Running commands over `ssh sar-vm "..."` from PowerShell mangles `$`, quotes and pipes. Copy a script over with `scp` and run it with `ssh sar-vm "tr -d '\r' < /tmp/script.sh | bash"`, or just work in an interactive SSH session.
