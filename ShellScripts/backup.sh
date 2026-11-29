#!/bin/bash
# Author: Shaksham

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

FILENAME="backup_$TIMESTAMP.tar.gz"

if tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then

    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)

    echo "Backup created successfully!"
    echo "Filename: $FILENAME"
    echo "Size: $SIZE"
    echo "Location: $BACKUP_DIR"

    echo "$(date) - SUCCESS: $FILENAME ($SIZE)" >> "$BACKUP_DIR/backup.log"

else
    echo "Backup failed."
    echo "$(date) - FAILED: $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
