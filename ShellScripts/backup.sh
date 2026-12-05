#!/bin/bash
# Author: Nupur Shree
# Purpose: Create a compressed backup of a specified folder

# Check whether an argument was provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="${1%/}"

# Check whether the folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder does not exist: $SOURCE_DIR"
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

# Generate timestamp and archive filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create backup directory
mkdir -p "$BACKUP_DIR"

echo "Starting backup of: $SOURCE_DIR"

# Create compressed archive
if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)

    echo "$(date): SUCCESS - $ARCHIVE ($SIZE)" >> "$LOG_FILE"

    echo "Backup completed successfully!"
    echo "Archive: $ARCHIVE"
    echo "Size: $SIZE"
else
    echo "Backup failed!"
    echo "$(date): FAILED - $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi
