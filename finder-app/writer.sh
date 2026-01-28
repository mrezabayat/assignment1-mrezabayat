#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Needs two args, first path to a file, second string to write"
    exit 1
fi

writefile="$1"
writestr="$2"

if [ ! -f "$writefile" ]; then
    mkdir -p $(dirname "$writefile")
    if [ $? -ne 0 ]; then
        echo "Failed to create directory"
        exit 1
    fi
fi

echo "$writestr" > $writefile