#!/bin/bash

LOG="/home/ubuntu/linux-system-monitor/logs/system.log"

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')

MEM=$(free -m | awk '/Mem:/ {print $3}')

DISK=$(df -h / | awk 'NR==2 {print $5}')

TIME=$(date)

echo "$TIME CPU:$CPU MEM:${MEM}MB DISK:$DISK" >> "$LOG" 2>&1