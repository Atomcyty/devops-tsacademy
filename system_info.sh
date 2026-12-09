#!/bin/bash

echo "=============================="
echo " LINUX SYSTEM INFORMATION"
echo "=============================="

echo "Username: $(whoami)"

echo "Hostname: $(hostname)"

echo "Date: $(date)"

echo "Uptime:"
uptime

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

echo "=============================="
echo " SYSTEM CHECK COMPLETED"
echo "=============================="
