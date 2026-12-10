
#!/bin/bash

# Project: Linux Server Health Monitoring Toolkit
# Platform: RHEL 8.7
# Purpose: Collect and analyse server health information

# Locate project directories
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

# Load configuration
CONFIG_FILE="$PROJECT_DIR/config.conf"

if [[ ! -r "$CONFIG_FILE" ]]; then
    echo "ERROR: Configuration file not found or unreadable."
    exit 1
fi

source "$CONFIG_FILE"

# Validate configuration values
if ! [[ "$DISK_THRESHOLD" =~ ^[0-9]+$ ]] ||
   ! [[ "$MEMORY_THRESHOLD" =~ ^[0-9]+$ ]] ||
   (( DISK_THRESHOLD > 100 || MEMORY_THRESHOLD > 100 )); then
    echo "ERROR: Thresholds must be numbers between 0 and 100."
    exit 1
fi

# Display report header
echo "================================================"
echo "          LINUX SERVER HEALTH REPORT"
echo "================================================"

echo ""
echo "SERVER INFORMATION"
echo "------------------------------------------------"
echo "Hostname : $(hostname)"
echo "Date     : $(date)"
echo "Uptime   : $(uptime -p)"

# CPU load information
echo ""
echo "CPU LOAD INFORMATION"
echo "------------------------------------------------"
uptime

# Memory analysis
echo ""
echo "MEMORY USAGE"
echo "------------------------------------------------"

free -h

MEMORY_USAGE=$(free -b | awk 'NR==2 {printf "%.0f", ($3/$2)*100}')

echo "Memory Utilization: ${MEMORY_USAGE}%"

if (( MEMORY_USAGE >= MEMORY_THRESHOLD )); then
    echo "Memory Status: WARNING"
else
    echo "Memory Status: NORMAL"
fi

# Disk analysis
echo ""
echo "DISK USAGE"
echo "------------------------------------------------"

df -hT /

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Root Filesystem Utilization: ${DISK_USAGE}%"

if (( DISK_USAGE >= DISK_THRESHOLD )); then
    echo "Disk Status: WARNING"
else
    echo "Disk Status: NORMAL"
fi

# Top memory-consuming processes
echo ""
echo "TOP 5 MEMORY-CONSUMING PROCESSES"
echo "------------------------------------------------"

ps -eo pid,comm,%mem --sort=-%mem | head -6

# Top CPU-consuming processes
echo ""
echo "TOP 5 CPU-CONSUMING PROCESSES"
echo "------------------------------------------------"

ps -eo pid,comm,%cpu --sort=-%cpu | head -6

# Logged-in users
echo ""
echo "LOGGED-IN USERS"
echo "------------------------------------------------"

who

# Failed SSH authentication attempts
echo ""
echo "FAILED SSH LOGIN ATTEMPTS"
echo "------------------------------------------------"

if [[ -r /var/log/secure ]]; then
    grep "Failed password" /var/log/secure | tail -5 || true
else
    echo "Authentication log unavailable or permission denied."
fi

echo ""
echo "================================================"
echo "             HEALTH REPORT COMPLETED"
echo "================================================"

