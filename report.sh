lineNum=1
numOfLinesInFile=$(wc -l < inventory.txt)
echo "Choose one of these to report:"
echo "1.Display low-stock medicines."
echo "2.Show expired medicines."
echo "3.Generate sales reports for a given period."
echo "4.Display top k medicines according to the purchase quantity."
read op
case "$op" in 
1)
echo "Enter the quantity to display the low-stock meds"
read lowStockQuantity
./check.sh $lowStockQuantity
;;
2)cat expDateMed.txt;;
3)./generatAtPeriod;;
4)./top.sh 

;;
esac