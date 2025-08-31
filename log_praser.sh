#!/bin/bash

grep -i "error" /var/log/syslog > error.log
wc -l error.log

