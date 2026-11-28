#!/usr/bin/env bash

count=0
for item in file1 file2 file3; do
    count=$((count + 1))
    echo "Checking item $count: $item"
done
echo "Bash script finished checking $count items."
