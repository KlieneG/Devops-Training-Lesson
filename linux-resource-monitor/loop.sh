#!/bin/bash

interval=60
script_dir=$(dirname "$0")

while true; do
    bash "$script_dir/monitoring.sh"
    sleep "$interval"
done
