#!/bin/sh
read -p "sourcePath? " src
read -p "tarName? " tarname
read -p "compression? " compression
if  [[ $compression == n* ]]; then
    FLAGS="-cvf"
else
    FLAGS="-cv${compression}f"
fi
tar -cvf - $src | split -d -b 500GB - $tarname.