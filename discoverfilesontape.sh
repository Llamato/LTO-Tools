TapeDrive=/dev/nst0
Index='./LTO Index'
destDir='../LTO Buffer'
currentFile=1
bs=2048k
TapeStatus=$(mt -f $TapeDrive status | tail -n1)
while true; do
    echo "Copying $TapeDrive:$currentFile to $destDir/$currentFile"
    if ! dd if=$TapeDrive of="$destDir/$currentFile" bs=$bs  2>/dev/null; then
        echo "Reached end of data or tape error"
        break
    fi

    if [ ! -s "$destDir/$currentFile" ]; then
        echo "Empty file - likely end of data"
        rm "$destDir/$currentFile"
        break
    fi 
    currentFile=$((currentFile+1))
done
echo "Tape at EOD. No more files on tape"
