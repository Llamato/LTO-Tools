#!/bin/sh
TapeDrive=/dev/nst0
Index='./LTO Index'
destDir='../LTO Buffer'
blockSize=2048k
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
FileList=$(cat "$Index/$Mam.txt")
currentFile=1
oIFS=$IFS
IFS=' '
echo $FileList | while read File; do
    echo "$currentFile) $File"
    currentFile=$((currentFile+1))
done
echo "0) all files"
read -p "Files to be transferred? " selectedFiles
if  [[ "$selectedFiles" == "0" ]]; then
	mt -f $TapeDrive rewind
	echo $FileList | while read File; do
			FileName=$(echo $File | tr -d '\r' | tr -d '\n')
			echo "Copying $FileName to $destDir/$FileName"
    		dd if="$TapeDrive" bs=$blockSize | mbuffer -m 32G -P 90 -s $blockSize if=$TapeDrive bs=$blockSize | dd of="$destDir/$FileName" bs=$blockSize
	done
else
	selectedFiles=$(echo $selectedFiles | tr " " "\n")
	currentFile=1
	echo $selectedFiles | while read selectedFile; do
		echo $FileList | while read File; do
			if [[ $currentFile -eq $selectedFile ]]; then
				FileName=$(echo $File | tr -d '\r' | tr -d '\n')
				echo "Copying $FileName to $destDir/$FileName"
				mt -f $TapeDrive asf $(($selectedFile-1))
				dd if="$TapeDrive" bs=$blockSize | mbuffer -m 32G -P 90 -s $blockSize if=$TapeDrive bs=$blockSize | dd of="$destDir/$FileName" bs=$blockSize
			fi
			currentFile=$((currentFile+1))
		done
	done
fi
IFS=$oIFS
