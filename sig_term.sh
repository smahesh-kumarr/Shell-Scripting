#!/bin/bash

trap 'echo "Script interrupted. Cleaning up..."; exit 1' SIGINT SIGTERM

echo "Script Running"
sleep 30 
echo "completed"

