#!/bin/bash
# Author: Shaksham

echo "========================================"
echo "       SYSTEM INFORMATION REPORT"
echo "========================================"

echo "Name: Shaksham"
echo "Roll Number: 2601730221"
echo "Date: $(date)"

echo ""
echo "CPU Information:"
lscpu | grep "Model name:"
lscpu | grep "Core(s) per socket:"

echo ""
echo "Memory Information:"
free -h | awk '/^Mem:/ {print "Total: "$2 "\nUsed: "$3}'

echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu | sort -k3 -nr | head -3

echo ""
echo "========================================"
echo "Report generated successfully."
echo "========================================"
