#!/bin/bash
# Project: SAP Basis Professional Daily Check Tool
# Target: Capgemini / BMW Internship
# Purpose: Automate system health monitoring with professional output

# --- 颜色定义 ---
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "========================================================="
echo "   SAP Basis System Daily Check - $(date '+%Y-%m-%d %H:%M')"
echo "========================================================="

# 1. 检查磁盘空间 (Storage Status)
echo -e "\n[Step 1] Checking File System Capacity..."
DISK_USAGE=$(df -h | grep '/' | awk '{ print $5 }' | head -n 1 | cut -d'%' -f1)

if [ "$DISK_USAGE" -lt 80 ]; then
    echo -e "Overall Disk Usage: ${GREEN}OK ($DISK_USAGE%)${NC}"
else
    echo -e "Overall Disk Usage: ${RED}CRITICAL ($DISK_USAGE%)${NC}"
fi

# 2. 模拟 SAP 核心进程监控 (Service Status)
echo -e "\n[Step 2] Monitoring Core SAP Processes (Simulated)..."
SERVICES=("mysql" "nginx")

for service in "${SERVICES[@]}"
do
    if ps -ef | grep -v grep | grep "$service" > /dev/null; then
        echo -e "Service [$service]: ${GREEN}Running${NC}"
    else
        echo -e "Service [$service]: ${RED}Stopped${NC}"
    fi
done

# 3. 内存与性能压力 (Performance) - 修复百分比算法
echo -e "\n[Step 3] Performance Summary (Memory)..."
free -m | awk 'NR==2{printf "Memory Usage: %sMB / %sMB (%.2f%%)\n", $3,$2,$3*100/$2 }'

# 4. 模拟 SAP 后台作业监控 (Background Jobs)
echo -e "\n[Step 4] Checking Background Jobs (Crontab)..."
JOB_COUNT=$(crontab -l 2>/dev/null | grep -v '^#' | wc -l)

if [ "$JOB_COUNT" -gt 0 ]; then
    echo -e "Scheduled Jobs: ${GREEN}$JOB_COUNT active tasks found.${NC}"
else
    echo -e "Scheduled Jobs: ${RED}No active jobs found! (Warning)${NC}"
fi

echo -e "\n========================= END ==========================="
echo -e "Report Generated Successfully. Ready for Review."