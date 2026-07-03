#!/bin/bash

REPORT=/opt/Info-origin/logs/users.txt   # add a report file path

cat /etc/passwd >> $REPORT
who >> $REPORT
last >> $REPORT
groups >> $REPORT

