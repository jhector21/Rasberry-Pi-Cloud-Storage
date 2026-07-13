#!/bin/bash

THRESHOLD=85

echo "NAS Storage Health Check"
echo "========================"
echo

df -hP | awk 'NR > 1 {print $5, $6}' | while read -r usage filesystem; do
    percentage="${usage%\%}"

    if ! [[ "$percentage" =~ ^[0-9]+$ ]]; then
        continue
    fi

    if [ "$percentage" -ge "$THRESHOLD" ]; then
        echo "[WARNING] $filesystem is ${percentage}% full"
    else
        echo "[OK] $filesystem is ${percentage}% full"
    fi
done
