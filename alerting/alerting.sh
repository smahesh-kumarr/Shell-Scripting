#!/bin/bash

grep -i "error" /var/log/syslog > error.log

ERROR_COUNT=$(wc -l < error.log)

THRESHOLD=10

if [ "$ERROR_COUNT" -gt "$THRESHOLD" ]; then
   echo "ALERT: Found $ERROR_COUNT errors in the syslogs!" | mail -s "System Error Alert" maheshkumar08042006@gmail.com
fi

