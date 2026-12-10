#!/bin/bash
# Author: Ram N Malhotra (2601410037)

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

if [ ! -d "$1" ]; then
  echo "Error: Folder '$1' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$1")" "$(basename "$1")"

if [ $? -eq 0 ]; then
  SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
  echo "Success: Backup created at $ARCHIVE_PATH (Size: $SIZE)"
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: $ARCHIVE_NAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: Backup failed."
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: $ARCHIVE_NAME" >> "$BACKUP_DIR/backup.log"
  exit 1
fi
