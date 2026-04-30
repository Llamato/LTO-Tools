#!/bin/sh
read -p "find? " searchFor
cd "LTO Index"
rg -i $searchFor --type txt *
cd ..