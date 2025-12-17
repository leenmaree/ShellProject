lineNum=1
numOfLinesInFile=$(wc -l < inventory.txt) #The number of lines in the inventory.txt file
today=$(date +%F) #Today's date without any addition such as day name
while [ $lineNum -le $numOfLinesInFile ]
do
tmpDate=$(sed -n "${lineNum}p" inventory.txt| cut -d ',' -f3 | cut -d ':' -f2) #gives the date of each inventory operation
if [ $today = $tmpDate ] #Removes the medicines which its date equal today's date (expired)
then
tmpName=$(sed -n "${lineNum}p" inventory.txt | cut -d ',' -f1) #Gives the name of medicine that is expired
sed -n "${lineNum}p" inventory.txt >> expDateMed.txt #add the expired medicine to expDateMed.txt
./remove.sh "$tmpName" #Remove the expired medicine from the inventory.txt
fi
lineNum=$((lineNum + 1))
done
echo "Choose your operation:"
echo "1-Search for medicines by name or category."
echo "2-Retrieve customer purchase history."
read choice1
if [ $choice1 = "1" ]
then
echo "Choose the way you need to search by :"
echo "1.Name"
echo "2.category"
read choice
case "$choice" in
1) while [ true ]
do
echo "Enter the name of the medicine that you want to search for:"
read searchName
numOfline=$(grep -n "$searchName" inventory.txt | cut -d ':' -f1) #The number of lines inventory file
tmpName=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f1 | cut -d ':' -f2) #Gives the name of medicine that user need to search for
if [ "$tmpName" != "$searchName" ]
then 
echo "Name is not exist!"
else
sed -n "${numOfline}p" inventory.txt #Print the medicine that user need to search for
break
fi
done;;
2) while [ true ]
do
echo "Enter the category of the medicine that you want to search for:"
read searchCategory
numOfline=$(grep -n "$searchCategory" inventory.txt | cut -d ':' -f1) #The number of lines inventory file
tmpCategory=$(sed -n "${numOfline}p" inventory.txt | cut -d ',' -f5 | cut -d ':' -f2) #Gives the category of medicine that user need to search for 
echo $tmpcategory
if [ "$tmpCategory" != "$searchCategory" ]
then 
echo "Category does not exist!"
else
sed -n "${numOfline}p" inventory.txt #Print the medicine that user need to search for
break
fi
done;;
esac
elif [ $choice1 = "2" ]
then 
echo "Enter the name of customer"
read cusname
grep "${cusname}" customer.txt
fi