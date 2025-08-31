#!/bin/bash

# Step 1: Extract errors from syslog
grep -i "error" /var/log/syslog > error.log

# Step 2: Count the number of errors
ERROR_COUNT=$(wc -l < error.log)

# Step 3: Set a threshold
THRESHOLD=10

# Step 4: Slack Webhook URL (replace with your actual Slack webhook)
WEBHOOK_URL="https://hooks.slack.com/services/XXXX/XXXX/XXXX"

# Step 5: Compare and send alert
if [ "$ERROR_COUNT" -gt "$THRESHOLD" ]; then
    MESSAGE="⚠️ ALERT: Found $ERROR_COUNT errors in syslog on $(hostname)"
    curl -X POST -H 'Content-type: application/json' \
        --data "{\"text\":\"$MESSAGE\"}" $WEBHOOK_URL
fi
