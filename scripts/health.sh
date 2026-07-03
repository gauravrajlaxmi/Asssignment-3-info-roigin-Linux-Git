#!/bin/bash

REPORT=/opt/Info-origin/logs/health.txt   # change path from company-app → Info-origin

echo "CPU" >> $REPORT
top -bn1 >> $REPORT

echo "Memory" >> $REPORT
free -h >> $REPORT

echo "Disk" >> $REPORT
df -h >> $REPORT

echo "Services" >> $REPORT
systemctl list-units --type=service --state=running >> $REPORT

echo "Internet" >> $REPORT
ping -c2 google.com >> $REPORT

echo "Uptime" >> $REPORT
uptime >> $REPORT

