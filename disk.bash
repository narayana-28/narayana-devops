#!/bin/bash

THRESHOLD=80
TO="admin@example.com"

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | cut -d'%' -f1)

echo "Current Disk Usage: $DISK_USAGE%"

if [ "$DISK_USAGE" -gt "$THRESHOLD" ]
then
    SUBJECT="Disk Space Alert"

    MESSAGE="Warning!

Disk usage on $(hostname) is ${DISK_USAGE}%.
Please clean up unnecessary files."

    echo "$MESSAGE" | mail -s "$SUBJECT" "$TO"

    echo "Email notification sent."
else
    echo "Disk usage is normal."
fi
