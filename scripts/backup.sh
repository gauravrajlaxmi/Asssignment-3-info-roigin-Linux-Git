#!/bin/bash

DATE=$(date +%F_%H-%M)

tar -czf /opt/Info-origin/backups/app_$DATE.tar.gz /opt/Info-origin/app

find /opt/Info-origin/backups -mtime +7 -delete

echo "$DATE Backup completed" >> /opt/Info-origin/logs/backup.log

