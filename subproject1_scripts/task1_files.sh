#!/usr/bin/env bash

BASE_DIR="$HOME/os_project/subproject1_scripts/demo_workspace"

echo "=== Step 1: Creating main directory (Absolute Path) ==="
if [ -d "$BASE_DIR" ]; then
    echo "Directory $BASE_DIR already exists. Skipping creation."
else
    mkdir -p "$BASE_DIR"
    echo "Created directory: $BASE_DIR"
fi

cd "$BASE_DIR" || exit 1

echo "=== Step 2: Creating three subdirectories (Relative Paths) ==="
for dir in docs logs archive; do
    if [ -d "./$dir" ]; then
        echo "Subdirectory ./$dir already exists."
    else
        mkdir "./$dir"
        echo "Created subdirectory: ./$dir"
    fi
done

echo "=== Step 3: Creating sample files ==="
for file in "./docs/report.txt" "./docs/notes.txt" "./logs/app.log" "./docs/temp_test.txt"; do
    if [ -f "$file" ]; then
        echo "File $file already exists."
    else
        echo "Sample content for $file" > "$file"
        echo "Created file: $file"
    fi
done

echo "=== Step 4: Copying, moving, and renaming files ==="
cp "./docs/report.txt" "./archive/report_backup.txt"
echo "Copied ./docs/report.txt to ./archive/report_backup.txt"

mv "./logs/app.log" "./archive/app.log"
echo "Moved ./logs/app.log to ./archive/app.log"

mv "./docs/notes.txt" "./docs/summary.txt"
echo "Renamed ./docs/notes.txt to ./docs/summary.txt"

echo "=== Step 5: Displaying resulting directory structure ==="
ls -R "$BASE_DIR"

echo "=== Step 6: Removing designated test file ==="
if [ -f "./docs/temp_test.txt" ]; then
    rm "./docs/temp_test.txt"
    echo "Removed designated test file: ./docs/temp_test.txt"
else
    echo "Test file ./docs/temp_test.txt not found."
fi

echo "=== Final directory structure ==="
ls -R "$BASE_DIR"
