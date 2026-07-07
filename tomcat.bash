#!/bin/bash

sudo dnf install java-17-amazon-corretto -y

cd /opt

sudo wget https://archive.apache.org/dist/tomcat/tomcat-9/v9.0.108/bin/apache-tomcat-9.0.108.tar.gz

sudo tar -xvzf apache-tomcat-9.0.108.tar.gz

sudo mv apache-tomcat-9.0.108 tomcat

sudo chmod +x /opt/tomcat/bin/*.sh

sudo /opt/tomcat/bin/startup.sh

echo "Tomcat installed successfully."

