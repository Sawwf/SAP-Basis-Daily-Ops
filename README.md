# SAP Basis - Linux Infrastructure Daily Check Script
> **Project Goal**: To provide a standardized, automated health monitoring toolkit for SAP infrastructure at the OS level.

## 🛠 Project Overview (项目概述)
This repository contains a professional Bash script developed for **SAP Basis** maintenance. It automates critical daily checks to ensure high system availability for enterprise environments like **BMW** or **Capgemini** projects.

## 🚀 Key Features (核心功能)
* **Storage Status**: Real-time monitoring of disk partitions with visual alerts (Red/Green).
* **Service Integrity**: Simulated checks for core SAP-related processes (e.g., Nginx, DB).
* **Performance Analysis**: Precise memory and swap usage calculations.
* **Background Jobs**: Monitoring system crontab tasks to ensure scheduled jobs are active.

## 📖 Technical Translation Section (CATTI 备考专区)
> *As a CATTI Level 3 candidate, I integrate technical English with SAP documentation.*

### Topic: SAP System Monitoring SOP (标准运维流程翻译)
**English Source**: "Regular monitoring of the system ensures that issues are identified before they impact business users."
**Professional Translation**: “对系统进行定期监控，可确保在问题影响到业务用户之前，将其识别并排查。”

## ⚙️ How to Use (如何使用)
1. Clone the repo: 
2. Grant execution permission: 
3. Run the check: =========================================================
   SAP Basis System Daily Check - 2026-04-06 15:54
=========================================================

[Step 1] Checking File System Capacity...
Overall Disk Usage: [0;32mOK (1%)[0m

[Step 2] Monitoring Core SAP Processes (Simulated)...
Service [mysql]: [0;32mRunning[0m
Service [nginx]: [0;32mRunning[0m

[Step 3] Performance Summary (Memory)...
Memory Usage: 887MB / 3719MB (23.85%)

[Step 4] Checking Background Jobs (Crontab)...
Scheduled Jobs: [0;32m2 active tasks found.[0m

========================= END ===========================
Report Generated Successfully. Ready for Review.
