#! /bin/bash

while ! systemctl  is-active --quite mysql 
do 
   echo "Still Wait for connecting"
   sleep 5
done
echo "MySQL is running"

