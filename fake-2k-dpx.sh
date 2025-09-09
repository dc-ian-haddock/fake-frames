#!/usr/bin/env bash
# builds 10M fake DPX files using DD
#

MAXCOUNT=10

if [ $# == 1 ]; then
    MAXCOUNT=$1
fi 

echo "$(date)"

i=0;
while [ $i -lt $MAXCOUNT ]; do

    frameNumber=$(printf "%04d" ${i})
    filename="moviename-${frameNumber}.dpx"

    if [ -f ${filename} ]; then
        echo "${filename} -- exists, skipping"
    else
        dd if=/dev/urandom of=./${filename} bs=1M count=12 status=none
        if [ $? != 0 ]; then
            echo "EXITING: dd error"; exit 1;
        fi
    echo "${filename}"
    fi
    
    i=$((i + 1))
done;

echo "$(date)"

exit 0
