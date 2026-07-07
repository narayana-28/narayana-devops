#!/bin/bash

THRESHOLD=80
TO="admin@example.com"

MEMORY=$(free | awk '/Mem/ {printf("%.0f"), $3/$2*100}')

echo "Current Memory Usage: ${MEMORY}%"

if [ "$MEMORY" -gt "$THRESHOLD" ]
then
    SUBJECT="Memory Usage Alert"

    MESSAGE="Warning!

Memory usage on $(hostname) is ${MEMORY}%.
Please investigate the running processes."

    echo "$MESSAGE" | mail -s "$SUBJECT" "$TO"

    echo "Email notification sent."
else
    echo "Memory usage is normal."
fi
