#!/bin/bash

echo "===== Linux Commands Demo Inside Docker Container ====="

echo "Current user: her_name_here"
echo

echo "Present working directory:"
pwd
echo

echo "List files in current directory:"
ls -lah
echo

echo "Current date and time:"
date
echo

echo "OS release info:"
cat /etc/os-release
echo

echo "Disk usage:"
df -h
echo

echo "Top 5 CPU consuming processes:"
ps aux --sort=-%cpu | head -n 5

echo
echo "===== Demo Finished ====="



