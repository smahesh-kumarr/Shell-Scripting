#!/bin/bash

servers=("server1" "server2" "server3")

for host in "${server[@]}"
do 
   echo "$host"
   ssh ubuntu@$host "cd /var/www/html && git pull origin main && systemctl restart service"
done 
