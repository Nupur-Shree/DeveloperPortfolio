#!/bin/bash

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo
echo "Operating System:"
grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2

echo
echo "Kernel:"
uname -r

echo
echo "CPU:"
lscpu | grep "Model name" | head -n 1

echo
echo "Memory Usage:"
free -h

echo
echo "Disk Usage:"
df -h /

echo
echo "System Uptime:"
uptime -p

echo
echo "=================================="
echo "       REPORT COMPLETED"
echo "=================================="
