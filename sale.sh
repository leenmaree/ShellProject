# asking about customer information to process sales 
today=$(date +%F)
echo "Enter customer's name :"
read custName 
echo "Enter customer's contact:"
read custContact
# asking for sale details 
while true
 do

    echo "Enter medicine name:"
    read name
    #searching for the name of the medicine in the inventory file 
medInfo=$(grep "^Name:$name," inventory.txt) 
   #checking whether the string is empty or not
if [ ${#medInfo} -eq 0 ]; then
echo "Error, medicine is not found"
echo "Error, medicine is not found" >> error.txt
echo "$today Error, medicine is not found " >> logs.txt
else
break
fi
done



#extracting the info for the medicine
tmpQuantity=$(echo "$medInfo" | cut -d',' -f2 | sed 's/Quantity://g'| tr -d '\n')
tmpPrice=$(echo "$medInfo" | cut -d',' -f4 | sed 's/Price://g'| tr -d '\n')
# checking whether the quantity is out of stock or not
while true 
do 
echo "Enter quantity to buy:"
read quantity 
if [ "$quantity" -gt "$tmpQuantity" ]; then
    echo "Error: Insufficient stock!" 
     echo "Error: Insufficient stock!" >> error.txt
     echo "$today Error: Insufficient stock! " >> logs.txt
else
break 
   
fi
done 
# calculation for total price
totalPrice=$(($quantity * $tmpPrice))
# generating a bill for the customer 
echo "------ Pharmacy Receipt ------"
echo "Customer: $custName"
echo "Medicine: $name"
echo "Quantity: $quantity"
echo "Price per unit: $tmpPrice"
echo "Total Price: $totalPrice"
echo "Thank you for your purchase!"
echo "-------------------------------"
#updating the quantity info on the inventory 
newQuantity=$(($tmpQuantity - $quantity))
numOfline=$(grep -n "$name" inventory.txt | cut -d ':' -f1)
tmpExpDate=$(sed -n "1,${numOfline}p" inventory.txt | cut -d ',' -f3)
tmpCategory=$(sed -n "1,${numOfline}p" inventory.txt | cut -d ',' -f5)
tmpPrice=$(sed -n "1,${numOfline}p" inventory.txt | cut -d ',' -f4)

./remove.sh $name

echo "Name:$name,Quantity:$newQuantity,$tmpExpDate,$tmpPrice,$tmpCategory," >>inventory.txt 

# save the purchase proccess to sales.txt
echo "Date : $today, Medicine Name :$name, Quantity :$quantity, Total price :$totalPrice" >> sales.txt
echo "Quantity:$quantity,Name:$name" >> meds.txt
# Save customer history
echo "Customer's name :$custName, Contact:$custContact, Medicine Name : $name , Quanity bought: $quantity" >> customer.txt

echo "Sale completed successfully"