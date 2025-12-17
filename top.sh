echo "Enter the value of K (top K medicines):"
read k
> total_sales.txt
# calculate the quantity for each medicine 

while read -r line
do
    name=$(echo "$line" | cut -d',' -f2 | cut -d':' -f2 | tr -d ' ')
    quantity=$(echo "$line" | cut -d',' -f3 | cut -d':' -f2 | tr -d ' ')

    found=0
    lineNum=1
    while read -r record
    do
        oldName=$(echo "$record" | cut -d',' -f1)
        oldQuantity=$(echo "$record" | cut -d',' -f2)
        if [ "$oldName" = "$name" ]; then
            newQuantity=$((oldQuantity + quantity))
            sed -i "${lineNum}s/.*/$name,$newQuantity/" total_sales.txt
            found=1
            break
        fi
        lineNum=$((lineNum + 1))
    done < total_sales.txt

    if [ $found -eq 0 ]; then
        echo "$name,$quantity" >> total_sales.txt
    fi
done < sales.txt

# sorting the data according to the total quantity 
sort -t',' -r -n -k2 total_sales.txt > sorted_sales.txt
# printing the data
echo "Top $k medicines by quantity sold:"
counter=0
while read -r line
do
    echo "$line"
    counter=$((counter + 1))
    if [ "$counter" -eq "$k" ]; then
        break
    fi
done < sorted_sales.txt
