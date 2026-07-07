#!/bin/bash

STATUS=$(systemctl is-active nginx)

if [ "$STATUS" = "active" ]; then
    echo "Nginx is already running."
else
    echo "Nginx is not running."
    sudo systemctl start nginx
    echo "Nginx started successfully."
fi
