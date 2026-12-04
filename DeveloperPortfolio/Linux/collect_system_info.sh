#!/usr/bin/env bash
# Collect a small system profile using standard Linux commands.
set -u

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUT_FILE="$SCRIPT_DIR/system_info.txt"

{
    echo "LINUX SYSTEM PROFILE"
    echo "===================="
    echo
    echo "Generated on: $(date)"
    echo "Current user: $(whoami)"
    echo "Working directory: $(pwd)"
    echo
    echo "SYSTEM"
    uname -a
    echo
    echo "DISK USAGE"
    df -h
    echo
    echo "MEMORY"
    if command -v free >/dev/null 2>&1; then
        free -h
    else
        echo "'free' command is not available on this system."
    fi
    echo
    echo "UPTIME"
    uptime
} > "$OUT_FILE"

echo "System report saved to: $OUT_FILE"
