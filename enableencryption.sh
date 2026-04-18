#!/bin/sh

echo "Keys:"
currentFile=1
for key in ./keys/*.txt; do
    filename=$(basename "$key" .txt)
    echo "$currentFile) $filename"
    currentFile=$((currentFile+1))
done

read -p "Key? " selectedKey

currentFile=1
for key in ./keys/*.txt; do
    if [ $currentFile -eq $selectedKey ]; then
        selectedKeyFile="$key"
        break
    fi
    currentFile=$((currentFile+1))
done

echo "Selected: $selectedKeyFile"
stenc -f /dev/nst0 -e on -d mixed -a 1 -k "$selectedKeyFile"
