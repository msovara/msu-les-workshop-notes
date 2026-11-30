#!/usr/bin/env bash
# Latest model time and ETA for every workshop run that has not finished, plus GPU use.
# Run on the VM: bash eta.sh
set -u
date
for dir in ~/workshop/run/gauteng/*/ ~/workshop/run/moscow/*/; do
    [[ -e $dir/.mpi-exit-code ]] && continue
    for log in "$dir"*.log; do
        [[ -f $log && $(basename "$log") != mpi.log ]] || continue
        line=$(grep -a 'time:' "$log" | tail -1 | sed 's/^[[:space:]>]*//')
        [[ -n $line ]] && printf '%-40s %-11s %s\n' "$(basename "$dir")" "$(basename "$log")" "$line"
    done
done
nvidia-smi --query-gpu=memory.used,memory.total,utilization.gpu --format=csv,noheader
