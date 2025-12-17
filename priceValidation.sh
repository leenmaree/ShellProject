today=$(date +%F)
if ! [[ "$1" =~ ^[0-9]+$ ]]; then
    echo "Error: Price must be a number!"
        echo "Error: Price must be a number!" >> error.txt
       echo "$today Error: Price must be a number! " >> logs.txt
    exit 1
fi
exit 0