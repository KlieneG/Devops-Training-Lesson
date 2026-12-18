# Linux Resource Monitoring

A simple Bash script that monitors Linux system resources and displays the results in a timestamped single-line format.

## Features

- Disk free space
- CPU utilization
- Top 5 processes
- System uptime
- Failed login count
- RAM usage

## Manual Execution

bash linux-resource-monitor/monitoring.sh

## Continuous Monitoring

The `loop.sh` script repeatedly executes the monitoring script.

bash linux-resource-monitor/loop.sh

The default waiting interval is 60 seconds. To change the interval, edit the following variable inside `loop.sh`:

interval=60

Press Ctrl+C to stop manual continuous monitoring.

## Crontab

Create the log directory:
mkdir -p ~/monitoring-logs

Open the crontab configuration:
crontab -e

Refer to `crontab.txt` for the scheduled command. Update the script path to match your environment.

View the monitoring logs:

tail -f ~/monitoring-logs/monitoring.log

Disable the monitoring Cron entry before using the Systemd service to avoid duplicate monitoring.

## Systemd Service

The Systemd service manages the continuous monitoring loop and automatically restarts it if the process unexpectedly exits.

Create the log directory:

mkdir -p ~/monitoring-logs

Review the username and file paths inside `systemd/monitoring.service` before installation.

Install the service:

sudo cp linux-resource-monitor/systemd/monitoring.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now monitoring.service


Check the service status:
systemctl status monitoring.service --no-pager


View the monitoring logs:
tail -f ~/monitoring-logs/systemd-monitoring.log

View the error log:
cat ~/monitoring-logs/systemd-error.log

Stop the service:
sudo systemctl stop monitoring.service


Disable automatic startup:
sudo systemctl disable monitoring.service

## GitHub Actions

The workflow validates Bash syntax, script execution, single-line output, and the presence of the six monitoring metrics.

## Limitations

- WSL must remain running for continuous monitoring.
- Monitoring intervals include the script execution time.
- Failed login information depends on authentication log availability and matching log entries.
- Disk monitoring checks the Linux root filesystem.
- Log rotation is not yet implemented.
- CI does not verify actual Systemd or Cron execution.
