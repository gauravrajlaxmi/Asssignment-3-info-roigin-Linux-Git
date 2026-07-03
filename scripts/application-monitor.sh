#!/bin/bash

systemctl is-active nginx

if [ $? -ne 0 ]
then
    systemctl restart nginx
    echo "$(date) restarted" >> /opt/Info-origin/logs/monitor.log   # change path
    echo "ALERT" >> /opt/Info-origin/logs/alerts.log               # change path
fi

