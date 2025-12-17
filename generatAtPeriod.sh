echo "Enter your period by specific time"
echo "Enter the beginning date"
read begDate
echo "Enter the end date"
read endDate
lineNum=1
numOfLinesInFile=$(wc -l < sales.txt)
while [ $lineNum -le $numOfLinesInFile ]
do 
tmpDate=$(sed -n "${lineNum}p" sales.txt | cut -d ',' -f1 | cut -d ':' -f2)
if [[ "$tmpDate" > "$begDate" || "$tmpDate" == "$begDate" ]] && 
       [[ "$tmpDate" < "$endDate" || "$tmpDate" == "$endDate" ]]
       then
       sed -n "${lineNum}p" sales.txt
fi
lineNum=$((lineNum + 1))
done