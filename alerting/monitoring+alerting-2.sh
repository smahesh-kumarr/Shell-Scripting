#!/bin/bash

# === Environment Variables ===
LOG_FILE="/var/log/syslog"         # Log file to monitor
KEYWORD="error"                    # Keyword to search
ALERT_EMAIL="admin@example.com"    # Where alerts should go

# === Trap signals (clean up on exit/interrupt) ===
trap "echo 'Script interrupted. Cleaning up...'; exit" SIGINT SIGTERM

# === Debugging option (uncomment to debug) ===
#set -x   # Debug mode (prints each command before executing)

# === Function: send alert ===
send_alert() {
    local line="$1"
    echo "ALERT: Found keyword '$KEYWORD' in logs on $(hostname): $line" \
    | mail -s "Log Alert on $(hostname)" $ALERT_EMAIL
}

# === Main Monitoring Loop ===
echo "Monitoring $LOG_FILE for keyword: $KEYWORD"
tail -Fn0 "$LOG_FILE" | \
while read line; do
    echo "$line" | grep -i "$KEYWORD" >/dev/null
    if [ $? -eq 0 ]; then
        send_alert "$line"
    fi
done
