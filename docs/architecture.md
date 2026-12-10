
# Project Architecture

## Overview

The Linux Server Health Monitoring Toolkit follows a
simple Bash-based execution workflow.

## Execution Flow

1. Administrator executes the health monitoring script.
2. Script identifies its project directory.
3. Configuration file is loaded.
4. Threshold values are validated.
5. System information is collected.
6. CPU, memory and disk information are analysed.
7. Resource utilisation is compared against thresholds.
8. Process and user information is collected.
9. Authentication logs are searched when accessible.
10. Health report is displayed.

## Components

### health-monitor.sh
Main Bash script responsible for collecting and
analysing server health information.

### config.conf
Stores administrator-defined resource utilisation
thresholds.

### reports/
Stores generated health reports locally.

## Design Considerations

- Configuration and script logic are maintained
  separately.
- Script execution does not depend on the current
  working directory.
- Resource thresholds can be customised.
- Protected authentication logs are accessed only
  when read permissions are available.

