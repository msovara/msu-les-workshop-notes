#!/usr/bin/env bash
# Stop one workshop run by its folder name, leaving other runs alone.
# Usage on the VM: bash stop_run.sh gauteng-local-trees-off-gpu
# DRY_RUN=1 bash stop_run.sh NAME shows what would be stopped without stopping it.
set -eu
if [[ $# -ne 1 ]]; then
    echo "Usage: bash stop_run.sh RUN_FOLDER_NAME" >&2
    exit 2
fi
name=$1
session=$(tmux list-panes -a -F '#{session_name} #{pane_current_path}' |
    awk -v n="$name" '$1 ~ /^sar-run-/ && $2 ~ ("/" n "$") {print $1; exit}')
if [[ -z $session ]]; then
    echo "No running session found for $name" >&2
    tmux list-panes -a -F '  #{session_name}  #{pane_current_path}' >&2
    exit 1
fi
pane_pid=$(tmux list-panes -t "$session" -F '#{pane_pid}')
mpirun_pid=$(pgrep -P "$pane_pid" mpirun || pgrep -P "$pane_pid" -f mpirun || true)
ranks=$( [[ -n $mpirun_pid ]] && pgrep -P "$mpirun_pid" || true)

echo "Stopping $name (session $session, mpirun ${mpirun_pid:-none}, ranks ${ranks//$'\n'/ })"
[[ -n ${DRY_RUN:-} ]] && { echo "Dry run: nothing stopped."; exit 0; }
[[ -n $mpirun_pid ]] && kill -TERM "$mpirun_pid" 2>/dev/null || true
sleep 5
for pid in $ranks; do kill -0 "$pid" 2>/dev/null && kill -TERM "$pid" 2>/dev/null || true; done
sleep 5
for pid in $ranks; do kill -0 "$pid" 2>/dev/null && kill -KILL "$pid" 2>/dev/null || true; done
tmux kill-session -t "$session" 2>/dev/null || true
echo "Stopped. Remaining sessions:"
tmux ls
