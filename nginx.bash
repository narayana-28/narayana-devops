#!/bin/bash

sudo dnf update -y
sudo dnf install nginx -y

sudo systemctl enable nginx
sudo systemctl start nginx
sudo systemctl status nginx

echo "Nginx installed successfully."

