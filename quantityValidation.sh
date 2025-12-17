today=$(date +%F)
if ! [[ "$1" =~ ^[0-9]+$ ]]; then
    echo "Error: Quantity must be a number!"
        echo "Error: Quantity must be a number!" >> error.txt
echo "$today Error: Quantity must be a number! " >> logs.txt
    exit 1
fi
exit 0