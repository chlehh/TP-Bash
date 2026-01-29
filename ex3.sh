#!/bin/bash
FICHIER=$1
while true
do
    while read IP
    do
        DATE=$(date '+%d/%m/%Y %H:%M')
        
        RESULT=$(ping -c 3 $IP 2>&1)
        
        if [ $? -eq 0 ]; then
            TEMPS=$(echo "$RESULT" | grep "avg" | awk -F'/' '{print $5}')
            echo "$IP $DATE $TEMPS ms" >> ping_log.txt
            echo "$(date '+%H:%M:%S') - $IP accessible - $TEMPS ms"
        else
            echo "$IP $DATE KO" >> ping_log.txt
            echo "$(date '+%H:%M:%S') - ERREUR: $IP inaccessible - KO"
        fi
        
    done < $FICHIER
    

    sleep 5
done