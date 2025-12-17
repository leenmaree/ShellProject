lineNum=1
numOfLinesInFile=$(wc -l < inventory.txt)

while [ $lineNum -le $numOfLinesInFile ]
do
tmpQuantity=$(sed -n "${lineNum}p" inventory.txt | cut -d ',' -f2|sed 's/Quantity://')
if [ $1 -ge $tmpQuantity ] 
then
sed -n "${lineNum}p" inventory.txt

fi
lineNum=$((lineNum + 1))
done