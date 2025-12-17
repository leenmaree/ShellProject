today=$(date +%F)
if [[ ! $1 =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
    echo "Error: Expiry date must be in YYYY-MM-DD format!"
    echo "Date is not valid" >> error.txt 
    echo  "$today Date is not valid" >> logs.txt
    exit 1
fi
exit 0