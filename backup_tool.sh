#!/bin/bash

# Simple Backup Tool

SOURCE_FOLDER="/mnt/c/Users/Admin/OneDrive/Desktop/docker/backup_project/test_folder"

BACKUP_FOLDER="/mnt/c/Users/Admin/OneDrive/Desktop/docker/backups"

MAX_BACKUPS=3
DRY_RUN=false

mkdir -p "$BACKUP_FOLDER"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="backup_$DATE"
BACKUP_PATH="$BACKUP_FOLDER/$BACKUP_NAME"

if [ "$DRY_RUN" = true ]; then
    echo "🧪 DRY RUN: Would copy $SOURCE_FOLDER to $BACKUP_PATH"
    exit 0
fi

# Copy folder
if [ -d "$SOURCE_FOLDER" ]; then
    cp -r "$SOURCE_FOLDER" "$BACKUP_PATH"
    if [ $? -eq 0 ]; then
        echo "✅ Backup successful! Saved as $BACKUP_PATH"
    else
        echo "❌ Backup failed during copy!"
        exit 1
    fi
else
    echo "❌ ERROR: Source folder does not exist!"
    exit 1
fi

# Cleanup old backups
cd "$BACKUP_FOLDER"
TOTAL=$(ls -1t | wc -l)
if [ "$TOTAL" -gt "$MAX_BACKUPS" ]; then
    OLD=$(ls -1t | tail -n +$((MAX_BACKUPS + 1)))
    for F in $OLD; do
        rm -rf "$F"
        echo "🧹 Deleted old backup: $F"
    done
fi

