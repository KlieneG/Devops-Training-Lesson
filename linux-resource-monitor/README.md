## Description

A simple Bash script that monitors Linux system resources
and displays the results in a single-line log format.

## Features

- Disk free space
- CPU utilization
- Top 5 processes
- System uptime
- Authentication failures
- RAM usage
- Timestamped logging
- Automated execution using Cron
- Automated execution using systemd

## Requirements

- Linux or Ubuntu WSL
- Bash
- Cron
- systemd

## Manual Execution

Run from the linux-resource-monitor directory:

```bash
bash monitoring.sh
```

## Logging

Create a log directory:

```bash
mkdir -p ~/monitoring-logs
```

Save monitoring results:

```bash
bash monitoring.sh >> ~/monitoring-logs/monitoring.log
```

## Cron Automation

Open Crontab:

```bash
crontab -e
```

Add the scheduled command from crontab.txt.
Adjust the script path if necessary.

Verify the scheduled task:

```bash
crontab -l
```

View monitoring logs:

```bash
tail -f ~/monitoring-logs/monitoring.log
```

## Systemd Automation

Disable the monitoring Cron entry before using systemd.

From the linux-resource-monitor directory, review the
service file and adjust the username and paths to match
your environment.

Copy the configuration files:

```bash
sudo cp systemd/monitoring.service /etc/systemd/system/
sudo cp systemd/monitoring.timer /etc/systemd/system/
```

Reload systemd:

```bash
sudo systemctl daemon-reload
```

Enable and start the timer:

```bash
sudo systemctl enable --now monitoring.timer
```

Check the timer:

```bash
systemctl status monitoring.timer
systemctl list-timers --all monitoring.timer
```

View monitoring logs:

```bash
tail -f ~/monitoring-logs/systemd-monitoring.log
```

Stop automatic execution:

```bash
sudo systemctl disable --now monitoring.timer
```

## Continuous Integration

GitHub Actions performs the following checks:

- Bash syntax validation
- Script execution
- Single-line output validation
- Required monitoring labels

## Known Limitations

- Disk monitoring checks the root filesystem only.
- Failed login monitoring depends on authentication logs.
- Authentication failure counts may include sudo failures.
- Cron and systemd require WSL to remain running.
- Log files grow continuously without log rotation.
- Configuration paths depend on the local environment.
- CI does not test Cron or systemd execution.
