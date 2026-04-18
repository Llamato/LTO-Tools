#!/bin/sh
TapeDrive=/dev/nst0
Index='./LTO Index'
BufferDir='../LTO Buffer'
SrcFiles=$(ls "$BufferDir")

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

TapeFiles=$(cat "$Index/$Mam.txt")
oIFS=$IFS
IFS=" "
echo $TapeFiles | while read File; do 
    echo "Deleting $File from $BufferDir/$File"
    rm "$BufferDir/$File"
done
IFS=$oIFS