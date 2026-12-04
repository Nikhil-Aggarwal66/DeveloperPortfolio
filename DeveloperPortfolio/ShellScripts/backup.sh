#!/usr/bin/env bash
# Back up the project's Linux folder to ShellScripts/backup.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
SOURCE_DIR="$PROJECT_DIR/Linux"
BACKUP_ROOT="$SCRIPT_DIR/backup"
BACKUP_DIR="$BACKUP_ROOT/Linux"

if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "Error: source folder not found: $SOURCE_DIR" >&2
    exit 1
fi

mkdir -p "$BACKUP_ROOT"
rm -rf -- "$BACKUP_DIR"
cp -a -- "$SOURCE_DIR" "$BACKUP_DIR"

echo "Backup completed."
echo "Source:      $SOURCE_DIR"
echo "Destination: $BACKUP_DIR"
