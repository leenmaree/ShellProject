today=$(date +%F)

if grep -i -q "^Name:$1," inventory.txt; then
    echo "Error: Medicine already exists in inventory!"
    echo "Duplicate!" >> error.txt
    echo "$today Duplicate! " >> logs.txt
   
    exit 1
fi
exit 0