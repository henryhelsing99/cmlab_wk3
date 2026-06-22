#!/bin/bash/

logfile="henryclasswork.log"

echo "Enter the IP address to search: "
read ip

if  grep "$ip" "$logfile"
then
 echo "IP ADDRESS FOUND"
else
 echo "IP ADDRESS NOT FOUND, CHECK ANOTHER"
fi


