#!/bin/bash

# Check whether a folder path was provided
if [ -z "$1" ]; then
    echo "Usage: $0 <folder_path>"
    exit 1
fi

SOURCE_DIR="${1%/}"

# Check whether the source folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder does not exist: $SOURCE_DIR"
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
FOLDER_NAME=$(basename "$SOURCE_DIR")
ARCHIVE="$BACKUP_DIR/${FOLDER_NAME}_${TIMESTAMP}.tar.gz"

# Create backup directory
mkdir -p "$BACKUP_DIR"

echo "Starting backup of: $SOURCE_DIR"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$FOLDER_NAME"; then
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
