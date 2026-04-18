#!/bin/sh
TapeDrive=/dev/nst0
Index='./LTO Index'
SrcDir='../LTO Buffer'
blockSize=2048k
FileList=$(ls "$SrcDir")

Mam=$(sg_read_attr -f 0x806 "$TapeDrive" | tr -d 'Barcode: ')
if [[ -n $Mam ]]; then
	echo "Automatically detected barcode: $Mam"
	if [[ ! -f "$Index/$Mam.txt" ]]; then
		echo "$Mam not found in $Index"
		read -p "Barcode? " Mam
	fi
else
	read -p "Barcode? " Mam
fi
oldIFS=$IFS
IFS="\n"
currentFile=0
FilesOnTape=$(cat "$Index/$Mam.txt")
if [[ -n $FilesOnTape ]]; then
	echo "Files currently on tape"
    	for File in $FilesOnTape; do
        	echo "$currentFile. $File"
        	currentFile=$((currentFile+1))
    done
fi

oldFileCount=$currentFile
#oldIFS=$IFS
IFS=" "
FilesInBuffer=$(ls "$SrcDir")
if [[ -n $FilesOnTape ]]; then
    echo "Files to be appended"
    echo $FilesInBuffer | while read File; do
        echo "$currentFile. $File"
        currentFile=$((currentFile+1))
    done
fi
ABORT="n"
read -p "Proceed [y:N]?" REPLY
	if [[ $REPLY =~ ^[Yy]$ ]]; then
		ABORT="n"
	else
		ABORT="y"
	fi

if [[ "$ABORT" == "n" ]]; then
    currentFile=$((oldFileCount+1))
    mt -f $TapeDrive eod
    echo $FileList | while read File; do
		echo "Copying $SrcDir/$File to $TapeDrive:$currentFile"
        dd if="$SrcDir/$File" of=$TapeDrive bs=2048k status=progress
		currentFile=$((currentFile+1))
		echo $File >> "./$Index/$Mam.txt"
	done
fi
IFS=$oldIFS


