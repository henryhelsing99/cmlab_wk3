#!bin/bash/

logfile="henryclasswork.log"

for user in root admin ubuntu
do
 num=$(grep "$user" "$logfile" | wc -l)
 echo "User $user appears $num times"

done
