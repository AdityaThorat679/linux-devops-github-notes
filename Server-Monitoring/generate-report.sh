#!/bin/bash

mkdir -p reports

{
echo "================================"
echo "PRODUCTION SERVER HEALTH REPORT"
echo "================================"

echo "Date:"
date

echo "Hostname:"
hostname

echo "Current User:"
whoami

echo "Server Uptime:"
uptime

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

echo "Running Processes:"
ps -ef | wc -l

} > reports/server-health-report.txt

echo "Health report generated successfully!"
