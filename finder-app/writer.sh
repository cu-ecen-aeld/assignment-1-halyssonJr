#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Missing arguments. <writefile> <writestr>"
    exit 1
fi

writefile="$1"
writestr="$2"

dirpath=$(dirname "$writefile")

if ! mkdir -p "$dirpath"; then
    echo "Failed to create the file"
    exit 1
fi

echo "$writestr" > "$writefile"

echo "writer.sh success"

exit 0