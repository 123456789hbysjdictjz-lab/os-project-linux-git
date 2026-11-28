#!/usr/bin/env bash

WORK_DIR="$HOME/os_project/subproject1_scripts/demo_workspace"
DATA_FILE="$WORK_DIR/logs/system_events.log"
REPORT_FILE="$WORK_DIR/docs/text_analysis_report.txt"

mkdir -p "$WORK_DIR/logs" "$WORK_DIR/docs"

cat << 'EOF' > "$DATA_FILE"
2026-11-28 08:00:01 INFO User login succeeded: sara
2026-11-28 08:05:12 ERROR Database connection failed
2026-11-28 08:10:45 WARNING Disk usage reached 82%
2026-11-28 08:15:30 INFO File uploaded: report.txt
2026-11-28 08:20:11 ERROR Database connection failed
2026-11-28 08:25:00 INFO Scheduled backup completed
2026-11-28 08:30:19 ERROR Authentication timeout
2026-11-28 08:35:44 WARNING High memory consumption
2026-11-28 08:40:10 INFO User login succeeded: sara
2026-11-28 08:45:55 ERROR Database connection failed
2026-11-28 08:50:02 INFO Session closed
EOF

echo "=== 1. Finding all .txt and .log files using 'find' ==="
find "$WORK_DIR" -type f \( -name "*.txt" -o -name "*.log" \)

echo "=== 2. Searching for 'ERROR' lines using 'grep' ==="
grep -n "ERROR" "$DATA_FILE"

echo "=== 3. Inspecting first 3 lines (head) and last 3 lines (tail) ==="
echo "-- First 3 lines --"
head -n 3 "$DATA_FILE"
echo "-- Last 3 lines --"
tail -n 3 "$DATA_FILE"

echo "=== 4. Sorting, deduplicating, and counting with pipes (sort | uniq -c) ==="
cut -d' ' -f3 "$DATA_FILE" | sort | uniq -c

echo "=== 5. Counting total lines and matching ERROR lines using 'wc' ==="
TOTAL_LINES=$(wc -l < "$DATA_FILE")
ERROR_COUNT=$(grep "ERROR" "$DATA_FILE" | wc -l)
TXT_FILES_COUNT=$(find "$WORK_DIR" -type f -name "*.txt" | wc -l)

echo "Total log lines: $TOTAL_LINES"
echo "Total ERROR lines: $ERROR_COUNT"
echo "Total .txt files found: $TXT_FILES_COUNT"

{
    echo "TEXT PROCESSING & SEARCH REPORT"
    echo "Generated on: $(date)"
    echo "----------------------------------------"
    echo "Total log entries: $TOTAL_LINES"
    echo "Total ERROR entries: $ERROR_COUNT"
    echo "Total .txt files in workspace: $TXT_FILES_COUNT"
    echo ""
    echo "Event Level Breakdown (sort | uniq -c):"
    cut -d' ' -f3 "$DATA_FILE" | sort | uniq -c
    echo ""
    echo "Detailed ERROR Matches (grep):"
    grep -n "ERROR" "$DATA_FILE"
} > "$REPORT_FILE"

echo "=== Report saved to: $REPORT_FILE ==="
cat "$REPORT_FILE"
