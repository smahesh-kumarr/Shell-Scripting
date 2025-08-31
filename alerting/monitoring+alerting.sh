#!/bin/bash
set -e

# Environment Variables
SERVICES=("nginx" "mysql" "docker")
ALERT_EMAIL="admin@example.com"
LOG_FILE="/home/masteradmin/service_monitor.log"

# Trap for cleanup
trap 'echo "Script stopped unexpectedly." | mail -s "Service Monitor Alert" $ALERT_EMAIL' SIGINT SIGTERM

check_service() {
    local service=$1
    systemctl is-active --quiet $service
    if [ $? -ne 0 ]; then
        echo "$(date) - $service is DOWN" >> $LOG_FILE
        echo "$service is DOWN on $(hostname)" | mail -s "Alert: $service DOWN" $ALERT_EMAIL
    else
        echo "$(date) - $service is running" >> $LOG_FILE
    fi
}

# Loop through all services
for service in "${SERVICES[@]}"; do
    check_service $service
done
