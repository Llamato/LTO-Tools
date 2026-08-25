#!/bin/bash
declare -A menu=(
 [1]="./findfile.sh:Find file in library"
 [2]="./readfromtape.sh:Read from tape"
 [3]="./writetotape.sh:Write to tape"
 [4]="./transferfilestobuffer.sh:Transfer files to buffer"
 [5]="./cleanbuffer.sh:Clean buffer"
 [6]="./appendtotape.sh:Append to tape"
 [7]="./discoverfilesontape.sh:Discover files on unindexed tape"
 [8]="./enableencryption.sh:Enable encryption"
 [9]="./disableencryption.sh:Disable encryption"
 [10]="./readbarcode.sh:Read barcode"
 [11]="./writebarcode.sh:Write barcode"
 [12]="./enablecompression.sh:Enable compression"
 [13]="./disablecompression.sh:Disable compression"
)

for key in "${!menu[@]}"; do
    IFS=':' read -r script desc <<< "${menu[$key]}"
    echo "$key) $desc"
done | sort -n

read -p "Action? " action

if [[ -n "${menu[$action]}" ]]; then
    IFS=':' read -r script desc <<< "${menu[$action]}"
    sudo bash "$script"
else
    echo "Invalid option"
fi