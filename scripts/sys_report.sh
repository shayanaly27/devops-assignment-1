#!/bin/bash
HOST=$(hostname)
TODAY=$(date +%F)
echo "Hostname: $HOST"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage of /:"
df -h /
