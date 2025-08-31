#!/bin/bash

start_service(){
 systemctl start $1
 echo "$1 service started"
}

stop_service(){
 systemctl stop $1
 echo "$1 service stopped"
}

status_service(){
 systemctl status $1
 echo "$1 service status"
}



case $2 in
  start) start_service $1 ;;
  stop)  stop_service $1 ;;
  status status_service $1 ;;
  *) echo "Instruct start | stop | status to the service mananger" ;;
esac
