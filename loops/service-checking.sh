#!/bin/bash

for service in docker nginx jenkins 
do 
  if systemctl is-active --quiet $service
  then 
     echo "$service is running"
  else
     echo "$service is not running"
  fi
done 

