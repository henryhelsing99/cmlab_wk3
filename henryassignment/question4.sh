#!/bin/bash/

logfile="henryclasswork.log"

while true
do
 clear
 echo "checking for failed password"
sleep 1 
 awk  '/Failed password/  {print $5, $6}' "$logfile"
 sleep 1
 done

