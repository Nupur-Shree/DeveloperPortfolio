#!/bin/bash
# Author: Nupur Shree
# Purpose: Generate a system information report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Nupur Shree"
echo "Roll Number: 2601730280"
echo "Date: $(date)"

echo
echo "Operating System:"
grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2

echo
echo "Kernel:"
uname -r

echo
echo "CPU Model:"
lscpu | grep "Model name" | head -n 1

echo
echo "CPU Core Count:"
lscpu | awk -F: '/^Core\(s\) per socket:/ {cores=$2} /^Socket\(s\):/ {sockets=$2} END {gsub(/ /,"",cores); gsub(/ /,"",sockets); print cores*sockets " cores"}'

echo
echo "Memory Usage:"
free -h | awk 'NR==1 {print $0} NR==2 {printf "Total: %s\nUsed: %s\n", $2, $3}'

echo
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo
echo "Disk Usage:"
df -h /

echo
echo "System Uptime:"
uptime -p

echo
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
