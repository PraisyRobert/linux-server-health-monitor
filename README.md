# linux-server-health-monitor
A Bash-based Linux server health monitoring toolkit that generates system reports including CPU, memory, disk usage, running processes, logged-in users, and authentication events.

# Linux Server Health Monitoring Toolkit

![Platform](https://img.shields.io/badge/Platform-RHEL%208.7-red)
![Language](https://img.shields.io/badge/Language-Bash-green)
![License](https://img.shields.io/badge/License-MIT-blue)
![Status](https://img.shields.io/badge/Status-Completed-success)

## Project Overview

The Linux Server Health Monitoring Toolkit is a Bash-based
system administration utility developed to collect and
analyse essential Linux server health information.

The tool generates a structured health report containing
system information, CPU load, memory utilisation, disk
usage, running processes, logged-in users and available
SSH authentication failure information.

It also evaluates memory and disk utilisation against
administrator-defined thresholds.

## Objectives

- Automate routine Linux server health checks.
- Reduce repetitive manual administration tasks.
- Identify high resource utilisation.
- Simplify basic server resource analysis.
- Practise Bash scripting and Linux administration.

## Technologies Used

- Red Hat Enterprise Linux 8.7
- Bash Shell Scripting
- Linux Command Line Utilities
- Git
- GitHub
- vi Editor

## Features

### 1. System Information
- Hostname
- Current date and time
- Server uptime

### 2. CPU Analysis
- CPU load information
- Top five CPU-consuming processes

### 3. Memory Analysis
- Total memory
- Used and available memory
- Memory utilisation percentage
- Configurable warning threshold

### 4. Disk Analysis
- Filesystem information
- Filesystem type
- Root filesystem utilisation
- Configurable warning threshold

### 5. Process Analysis
- Top five memory-consuming processes
- Top five CPU-consuming processes

### 6. User Information
- Currently logged-in users

### 7. Authentication Log Analysis
- Searches available RHEL authentication logs
  for failed SSH password attempts

## Project Structure

```text
linux-server-health-monitor/
│
├── README.md
├── LICENSE
├── .gitignore
├── config.conf
│
├── scripts/
│   └── health-monitor.sh
│
├── reports/
│
├── sample-output/
│
├── docs/
│
└── screenshots/
```

## Configuration

The configuration file allows administrators to
customise resource utilisation thresholds.

Example:

```bash
DISK_THRESHOLD=80
MEMORY_THRESHOLD=80
```

The script displays a WARNING when the corresponding
utilisation reaches or exceeds its configured threshold.

## Installation and Usage

Clone the repository:

```bash
git clone https://github.com/YOUR-USERNAME/linux-server-health-monitor.git
```

Navigate to the project:

```bash
cd linux-server-health-monitor
```

Give execution permission:

```bash
chmod +x scripts/health-monitor.sh
```

Execute:

```bash
./scripts/health-monitor.sh
```

Generate and save a report:

```bash
./scripts/health-monitor.sh | tee reports/health-report.txt
```

## Validation

Check Bash syntax:

```bash
bash -n scripts/health-monitor.sh
```

Test threshold behaviour by temporarily modifying
the values in config.conf.

## Testing Performed

- Verified script execution on RHEL 8.7.
- Validated Bash syntax.
- Verified system information collection.
- Tested memory utilisation calculation.
- Tested root filesystem utilisation calculation.
- Verified configurable threshold behaviour.
- Verified report generation.

## Limitations

- Designed for local server health reporting.
- Does not provide continuous monitoring.
- Does not send automated email or external alerts.
- Authentication log analysis depends on file
  availability and read permissions.
- Currently evaluates the root filesystem.

## Future Enhancements

- Automated report scheduling using cron.
- Email-based resource utilisation alerts.
- Multi-filesystem monitoring.
- Improved error handling.
- Ansible-based deployment.
- Centralised monitoring integration.

## Author

Praisy Robert

Linux System Administration | RHEL | Bash Scripting

Personal Linux Administration Portfolio Project

