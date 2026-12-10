#!/bin/bash
# Author: Ram N Malhotra (2601410037)

echo "=================================================="
echo "Name: Ram N Malhotra | Roll No: 2601410037 | Date: $(date)"
echo "=================================================="
echo "CPU Model & Cores:"
lscpu | grep -E "Model name|CPU\(s\):"
echo ""
echo "Memory (Total / Used):"
free -h | awk '/^Mem:/ {print "Total: " $2 " | Used: " $3}'
echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "=================================================="
echo "Report generated successfully."
