#!/bin/bash

# Source & destination
SOURCE="/home/$USER/Documents"
DEST="/home/$USER/backup"

# Create backup folder if not exists
mkdir -p $DEST

# Date format
DATE=$(date +%Y-%m-%d)

# Backup file name
BACKUP_FILE="$DEST/backup-$DATE.tar.gz"

echo "Starting backup..."

# Create compressed backup
tar -czf $BACKUP_FILE $SOURCE

echo "Backup completed: $BACKUP_FILE"

echo "Cleaning old log files..."

# Remove logs older than 7 days
find /var/log -type f -name "*.log" -mtime +7 -exec rm -f {} \;

echo "Old logs removed."

echo "Task completed."
