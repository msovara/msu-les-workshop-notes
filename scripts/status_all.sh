#!/usr/bin/env bash
# Workshop status check for every run that has not written its exit code yet.
# Run on the VM: bash status_all.sh
set -u
for dir in ~/workshop/run/gauteng/*/ ~/workshop/run/moscow/*/; do
    [[ -e $dir/.mpi-exit-code || ! -e $dir/mpi.log ]] && continue
    echo "==== $(basename "$dir")"
    python3 ~/workshop/script/check_run.py "$dir"
done
