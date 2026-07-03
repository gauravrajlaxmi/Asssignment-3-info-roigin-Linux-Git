#!/bin/bash

USE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ $USE -gt 80 ]
then
    echo "$(date) Disk $USE%" >> /opt/Info-origin/logs/alerts.log   # change path
fi

