#!/bin/bash

logfile="henryclasswork.log" 

for user in root admin ubuntu
do 
count=$(grep "$user" "$logfile" | wc -l)
echo "user "$user" appears "$count" times"
done

