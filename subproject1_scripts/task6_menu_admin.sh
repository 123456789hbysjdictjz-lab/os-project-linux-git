#!/usr/bin/env bash

# Positional argument $1 specifies the target workspace (defaults safely inside $HOME)
SAFE_ROOT="$HOME/os_project/subproject1_scripts"
TARGET_DIR="${1:-$SAFE_ROOT/demo_workspace}"

# Safety check: prevent operations outside the safe project directory
case "$TARGET_DIR" in
    "$SAFE_ROOT"*) ;;
    *)
        echo "SAFETY ERROR: Target directory must reside inside $SAFE_ROOT."
        exit 1
        ;;
esac

mkdir -p "$TARGET_DIR"

check_status() {
    local status=$1
    local action_name=$2
    if [ "$status" -eq 0 ]; then
        echo "[OK] $action_name completed successfully."
    else
        echo "[ERROR] $action_name failed with exit code $status."
    fi
}

run_dir_setup() {
    mkdir -p "$TARGET_DIR/docs" "$TARGET_DIR/logs" "$TARGET_DIR/archive"
    check_status $? "Directory structure verification"
    ls -R "$TARGET_DIR"
}

run_text_search() {
    read -rp "Enter keyword to search inside logs: " keyword
    if [ -z "$keyword" ]; then
        echo "[WARNING] Keyword cannot be empty."
        return 1
    fi
    if [ -f "$TARGET_DIR/logs/system_events.log" ]; then
        grep -n "$keyword" "$TARGET_DIR/logs/system_events.log"
        check_status $? "Log keyword search for '$keyword'"
    else
        echo "[ERROR] Log file not found at $TARGET_DIR/logs/system_events.log"
        return 1
    fi
}

run_sys_summary() {
    echo "User: $(whoami) | Host: $(hostname) | Date: $(date)"
    df -h "$TARGET_DIR"
    free -h
    check_status $? "System resource summary"
}

run_safe_backup() {
    local backup_dir="$SAFE_ROOT/backups"
    mkdir -p "$backup_dir"
    local archive="$backup_dir/menu_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    # Date-stamped filename prevents overwriting existing backups
    tar -czf "$archive" -C "$(dirname "$TARGET_DIR")" "$(basename "$TARGET_DIR")"
    check_status $? "Safe archive creation ($archive)"
}

# Main interactive loop
while true; do
    echo ""
    echo "=========================================="
    echo "   LINUX ADMIN MENU (Workspace: $(basename "$TARGET_DIR"))"
    echo "=========================================="
    echo "1) Verify & list workspace directories"
    echo "2) Search keyword in system logs"
    echo "3) Display quick system info summary"
    echo "4) Create safe timestamped backup"
    echo "5) Exit"
    read -rp "Choose an option [1-5]: " choice

    case "$choice" in
        1) run_dir_setup ;;
        2) run_text_search ;;
        3) run_sys_summary ;;
        4) run_safe_backup ;;
        5) echo "Exiting administration menu."; exit 0 ;;
        *) echo "[INVALID INPUT] Please enter a number between 1 and 5." ;;
    esac
done
