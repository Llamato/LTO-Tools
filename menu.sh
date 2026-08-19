#!/bin/sh
echo "1) Find file in library"
echo "2) Read from tape"
echo "3) Write to tape"
echo "4) Clean Buffer"
echo "5) Append to tape"
echo "6) Discover files on unindexed tape"
echo "7) Enable encryption"
echo "8) Disable encryption"
echo "9) Read Barcode"
echo "10) Write Barcode"
echo "11) Enable compression"
echo "12) Disable compression"
read -p "Action? " action

case $action in

1) bash "./findfile.sh" ;;
2) sudo bash "./readfromtape.sh" ;;
3) sudo bash "./writetotape.sh" ;;
4) sudo bash "./cleanbuffer.sh" ;;
5) sudo bash "./appendtotape.sh" ;;
6) sudo bash "./discoverfilesontape.sh" ;;
7) sudo bash "./enableencryption.sh" ;;
8) sudo bash "./disableencryption.sh" ;;
9) sudo bash "./readbarcode.sh" ;;
10) sudo bash "./writebarcode.sh" ;;
11) sudo bash "./enablecompression.sh" ;;
12) sudo bash "./disablecompression.sh" ;;

esac
