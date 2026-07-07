#!/bin/bash

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2+$4)}')

TO="admin@example.com"

if [ "$CPU" -gt 80 ]; then
    echo "CPU Usage is $CPU%" | mail -s "High CPU Alert" $TO
else
	echo "cpu usage is normal: $cpu%"
fi

