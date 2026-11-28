#!/usr/bin/env bash

REPORT_DIR="$HOME/os_project/subproject1_scripts/demo_workspace/docs"
mkdir -p "$REPORT_DIR"
SYS_REPORT="$REPORT_DIR/system_info_report.txt"

{
    echo "=========================================="
    echo "        SYSTEM INFORMATION REPORT         "
    echo "=========================================="
    echo ""

    echo "1. Current Logged-In User (whoami):"
    whoami
    echo "   -> Explanation: Displays the username of the currently active user."
    echo ""

    echo "2. Current System Date and Time (date):"
    date
    echo "   -> Explanation: Displays the current system date, time, and timezone."
    echo ""

    echo "3. System Hostname (hostname):"
    hostname
    echo "   -> Explanation: Displays the network name (hostname) of the machine."
    echo ""

    echo "4. Current Working Directory (pwd):"
    pwd
    echo "   -> Explanation: Prints the full absolute path of the current directory."
    echo ""

    echo "5. Disk Space Usage (df -h):"
    df -h
    echo "   -> Explanation: Reports total, used, and available disk space on mounted filesystems in human-readable units."
    echo ""

    echo "6. Memory Usage (free -h):"
    free -h
    echo "   -> Explanation: Displays total, used, and free RAM and swap memory in human-readable units."
    echo ""

    echo "7. Running Processes Snapshot (ps aux | head -n 10):"
    ps aux | head -n 10
    echo "   -> Explanation: Lists active running processes with their PID, CPU/memory usage, and command."
    echo ""
} > "$SYS_REPORT"

echo "System information report saved to: $SYS_REPORT"
echo "------------------------------------------"
cat "$SYS_REPORT"
