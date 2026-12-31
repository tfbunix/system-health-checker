#!/bin/bash
echo "=== System Health ==="
echo "Date: $(date)"
echo "Uptime: $(uptime -p)"
echo "CPU load: $(uptime | awk -F'load average:' '{print $2}')"
echo "Memory:"
free -h
echo "Disk:"
df -h /
echo "Top processes:"
ps aux --sort=-%cpu | head -6
