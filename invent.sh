lineNum=1
numOfLinesInFile=$(wc -l < inventory.txt)
today=$(date +%F)
while [ $lineNum -le $numOfLinesInFile ]
do
tmpDate=$(sed -n "${lineNum}p" inventory.txt| cut -d ',' -f3 | cut -d ':' -f2)
if [ "$today" = "$tmpDate" ] 
then
tmpName=$(sed -n "${lineNum}p" inventory.txt | cut -d ',' -f1)
sed -n "${lineNum}p" inventory.txt >> expDateMed.txt
./remove.sh "$tmpName"
fi
lineNum=$((lineNum + 1))
done
echo "Choose one of these operations:"
echo "1.Add new medicine"
echo "2.Update medicine details"
echo "3.Display the current inventory."
read b
case "$b" in
1) while true
 do
    echo "Enter medicine name:"
    read name
   ./duplicateValidation.sh $name
    if [ $? -eq 0 ]; then
        break
    fi
done

# entering the quantity with validation

while  true 
 do
    echo "Enter quantity:"
    read quantity
  ./quantityValidation.sh $quantity
    if [ $? -eq 0 ]; then
        break
    fi
done


while true
 do
    echo "Enter price:"
    read price
   ./priceValidation.sh $price
    if [ $? -eq 0 ]; then
        break
    fi
done


while true
 do
    echo "Enter expiry date (YYYY-MM-DD):"
    read expDate
 ./dateValidation.sh $expDate
    if [ $? -eq 0 ]; then
        break
    fi
done
echo "Enter the category :"
read category
echo "Name:$name,Quantity:$quantity,Expiry Date:$expDate,Price:$price,Category:$category," >>inventory.txt ;;
2) echo "Enter the name of the medicine that you want to update:"
read newName 
echo "Choose one of these to make the update :"
echo "1.Quantity"
echo "2.Price"
read update 
if [ "$update" -eq "1" ]
then

echo " Enter the new Quantity:"
read newQuantity 
numOfline=$(grep -n "$newName" inventory.txt | cut -d ':' -f1)
tmpName=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f1)
tmpExpDate=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f3)
tmpPrice=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f4)
tmpCategory=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f5)
./remove.sh $newName

echo "$tmpName,Quantity:$newQuantity,$tmpExpDate,$tmpPrice,$tmpCategory," >>inventory.txt 


elif [ "$update" -eq "2" ]
then
echo " Enter the new price:"
read newPrice
numOfline=$(grep -n "$newName" inventory.txt | cut -d ':' -f1)
tmpName=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f1)
tmpQuantity=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f2)
tmpExpDate=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f3)
tmpCategory=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f5)
./remove.sh $newName

echo "$tmpName,$tmpQuantity,$tmpExpDate,Price:$newPrice,$tmpCategory," >> inventory.txt 
fi

;;


3) cat inventory.txt;;

esac