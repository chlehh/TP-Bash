#!/bin/bash
IP=$1
while true
do
    ping -c 1 $IP > /dev/null
    
    if [ $? -eq 0 ]; then
        echo "$(date '+%H:%M:%S') - $IP est accessible"
    else
        echo "$(date '+%H:%M:%S') - ERREUR: $IP est inaccessible"
    fi
    
    sleep 2
done