#!/bin/sh
TapeDrive=/dev/nst0
Index='./LTO Index'
SrcDir='../LTO Buffer'
blockSize=2048k
FileList=$(ls "$SrcDir")

Mam=$(sg_read_attr -f 0x806 "$TapeDrive" | sed 's/Barcode: //g' | tr -d " \t\n\r")
if [[ -n $Mam ]]; then
	echo "Automatically detected barcode: $Mam"
	if [[ ! -f "$Index/$Mam.txt" ]]; then
		echo "$Mam not found in $Index"
		read -p "Barcode? " Mam
	fi
else
	read -p "Barcode? " Mam
fi

FilesOnTape=$(cat "$Index/$Mam.txt")
ABORT="n"
if [[ -n $FilesOnTape ]]; then
	echo "Found Files on tape"
	echo "$FilesOnTape"
	read -p "Overwrite [y:N]?" REPLY
	if [[ $REPLY =~ ^[Yy]$ ]]; then
		ABORT="n"
		rm "$Index/$Mam.txt"
	else
		ABORT="y"
	fi
fi

oIFS=$IFS
IFS=" "
currentFile=1
if [[ "$ABORT" == "n" ]]; then
	mt -f $TapeDrive rewind
	touch "$Index/$Mam.txt"
	echo $FileList | while read File; do
		echo "Copying $SrcDir/$File to $TapeDrive:$currentFile"
		dd if="$SrcDir/$File" | mbuffer -m 32G -P 90 -s $blockSize | dd of="$TapeDrive" bs=2048k status=none
		currentFile=$((currentFile+1))
		echo "$File" >> "./$Index/$Mam.txt"
	done
fi
IFS=$oIFS
