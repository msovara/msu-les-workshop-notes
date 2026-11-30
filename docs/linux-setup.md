# Getting started on Linux

Part 1 runs in a terminal on **your own computer**. Everything after `ssh sar-vm` runs **on the VM**.

## Part 1: Connect to your workshop VM

1. Check SSH is installed:

   ```bash
   which ssh ssh-keygen
   ```

   If not: `sudo apt install openssh-client` (Ubuntu/Debian) or `sudo dnf install openssh-clients` (Fedora).

2. Make a key if you don't have one:

   ```bash
   ls ~/.ssh/id_ed25519.pub || ssh-keygen -t ed25519
   ```

3. Send the trainer your public key, the whole line, as one line:

   ```bash
   cat ~/.ssh/id_ed25519.pub
   ```

   Never send `~/.ssh/id_ed25519` (no `.pub`).

4. Wait for the trainer to send your server number, IP, login (usually `ubuntu`) and host fingerprint.

5. Open your SSH config:

   ```bash
   mkdir -p ~/.ssh && chmod 700 ~/.ssh
   nano ~/.ssh/config
   ```

6. Paste the entry from [`../ssh/config.example`](../ssh/config.example) at the top and replace `VM_PUBLIC_IP`.
   Save with **Ctrl+O**, **Enter**; exit with **Ctrl+X**. Then:

   ```bash
   chmod 600 ~/.ssh/config
   ```

7. Check:

   ```bash
   ssh -G sar-vm | grep -E '^(hostname|user|port|identityfile) '
   ```

8. Connect, and type `yes` only if the fingerprint matches the trainer's:

   ```bash
   ssh sar-vm
   ```

   `Permission denied (publickey)` usually means the trainer got only part of your key.

## Part 2: On the VM

9. Check the workshop and inputs (repeat the `source` line after every reconnect):

   ```bash
   cd ~/workshop && ls config
   source script/workshop-env.sh
   cat "$GAUTENG_INPUTS/VERSION"
   nvidia-smi
   df -h .
   ```

   `ls config` lists `gauteng` and `moscow` (the slides say `configs`, which is a typo). Version should be `20261125`.

10. First test run (about 30 s):

    ```bash
    bash script/smoke_gauteng.sh
    ```

    Copy the printed `CASE =`, `RUN_DIR =` and `COMPARE =` lines.

## Part 3: JupyterLab

11. Token, on the VM:

    ```bash
    source "$HOME/.conda/etc/profile.d/conda.sh" && conda activate base && jupyter server list
    ```

12. Tunnel, in a new terminal on your computer (leave it open):

    ```bash
    ssh -N -o ExitOnForwardFailure=yes -L 127.0.0.1:8888:127.0.0.1:8890 sar-vm
    ```

    Open <http://127.0.0.1:8888/lab> and paste the token.

13. Open `notebook/Gauteng_experiment_comparison.ipynb`, kernel **SAR Workshop (Python 3.12)**.
    Paste the three lines from step 10 at the top, set `FIELD = "wind"` in Section 2 and **Run → Run All Cells**.

## Next

- Full nested experiment: [`gauteng-nested.md`](gauteng-nested.md)
- Trying your own settings: [`editing-configs.md`](editing-configs.md)
