#!/bin/bash
# Script 6: Quick System Health Report

echo "======================================================"
echo " SYSTEM HEALTH REPORT - $(date +%Y-%m-%d)"
echo "======================================================"

echo ""

echo "[CPU INFO]"
awk -F': ' '/model name/ {print $2; exit}' /proc/cpuinfo

echo ""

echo "[MEMORY USAGE]"
free -h | awk 'NR==2{printf " Used: %s / Total: %s (Free: %s)\n",$3,$2,$4}'

echo ""

echo "[DISK USAGE]"
df -h | awk 'NR==1 || $6=="/" || $6=="/mnt/c" || $6=="/mnt/d"'

echo "[TOP 5 PROCESSES BY CPU]"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | awk 'NR>1 && $2!="ps" && $2!="awk" && $2!="bash" && $2!="tee" && count<5 {printf " %-22s PID:%-6s CPU:%-5s MEM:%s\n",$2,$1,$3,$4; count++}'

echo ""

echo "[UPTIME]"
uptime

echo "======================================================"
