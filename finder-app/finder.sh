#!/bin/bash

if [ $# -ne 2 ]; then
    exit 1
fi

filesdir="$1"
searchstr="$2"

if [ ! -d "$filesdir" ]; then
    echo "Diretory invalid"
    echo "Try use the complete path, use the command 'pwd'"
    exit 1
fi

echo "Path: $filesdir | Search to: $searchstr"

totalFiles=$(find "$filesdir" -type f | wc -l)
totalLines=$(grep -r "$searchstr" "$filesdir"  2>/dev/null | wc -l)
echo "The number of files are $totalFiles and the number of matching lines are $totalFiles"

exit 0
