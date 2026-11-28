#!/usr/bin/env bash

SOURCE_DIR="${1:-$HOME/os_project/subproject1_scripts/demo_workspace/docs}"
BACKUP_ROOT="$HOME/os_project/subproject1_scripts/backups"
RESTORE_DIR="$HOME/os_project/subproject1_scripts/restored_test"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_ROOT/docs_backup_${TIMESTAMP}.tar.gz"

echo "=== Step 1: Validating source directory ==="
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory '$SOURCE_DIR' does not exist. Backup aborted."
    exit 1
fi

mkdir -p "$BACKUP_ROOT" "$RESTORE_DIR"

echo "=== Step 2: Creating date-stamped backup archive ==="
tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

if [ $? -eq 0 ] && [ -f "$BACKUP_FILE" ]; then
    echo "SUCCESS: Backup created at $BACKUP_FILE"
else
    echo "FAILURE: Backup creation failed."
    exit 1
fi

echo "=== Step 3: Listing all available backups ==="
ls -lh "$BACKUP_ROOT"

echo "=== Step 4: Restoring a selected file from the backup ==="
tar -xzf "$BACKUP_FILE" -C "$RESTORE_DIR" "docs/report.txt"

if [ $? -eq 0 ] && [ -f "$RESTORE_DIR/docs/report.txt" ]; then
    echo "SUCCESS: Restored 'docs/report.txt' into $RESTORE_DIR/docs/report.txt"
    cat "$RESTORE_DIR/docs/report.txt"
else
    echo "FAILURE: File restoration failed."
    exit 1
fi
