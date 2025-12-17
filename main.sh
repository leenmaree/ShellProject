while [ true ]
do
echo  "choose one of these sections :" 
echo "1. Inventory Management"
echo "2. Sales Management"
echo "3. Reporting"
echo "4. Search Functionality"
read n 
case "$n" in 
1) ./invent.sh ;;
2) ./sale.sh ;;
3)./report.sh ;;
4)./search.sh  ;;
esac
done



