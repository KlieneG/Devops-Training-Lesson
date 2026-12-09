#!/bin/bash

export LC_ALL=C


timestamp=$(date '+%Y-%m-%d %H:%M:%S')


disk=$(df -h / | awk 'NR==2 {print $4}')


cpu=$(top -bn2 -d 1 | awk -F',' '/Cpu\(s\)/ {usage=100-$4} END {print usage "%"}')


processes=$(ps -eo comm,%cpu --sort=-%cpu | awk 'NR>=2 && NR<=6 {printf "%s(%s%%) ", $1, $2}')


system_uptime=$(uptime -p)


if [ -r /var/log/auth.log ]; then
    failed_login=$(grep -ic "authentication failure" /var/log/auth.log)
else
    failed_login="Unavailable"
fi


ram=$(free -h | awk '/^Mem:/ {print $3 "/" $2}')


echo "$timestamp | Disk Free: $disk | CPU Usage: $cpu | Uptime: $system_uptime | Failed Login: $failed_login | RAM Usage: $ram | Top Processes: $processes"
