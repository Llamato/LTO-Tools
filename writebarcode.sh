#!/bin/sh
read -p "Barcode? " Barcode
sg_write_attr /dev/nst0 0x806=$Barcode
