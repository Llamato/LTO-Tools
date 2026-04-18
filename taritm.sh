#!/bin/sh

# Minimal version
SOURCE_DIR="${1:-.}"
OUTPUT_DIR="${2:-.}"

mkdir -p "$OUTPUT_DIR"
cd "$SOURCE_DIR"

for dir in */; do
    dir_name="${dir%/}"
    if [ -d "$dir_name" ]; then
        tar -cf "$OUTPUT_DIR/${dir_name}.tar" "$dir_name"
    fi
done
