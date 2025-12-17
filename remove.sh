# This shell is to remove a line from the text file
numOfline=$(grep -n "$1" inventory.txt | cut -d ':' -f1)
sed -i '' "${numOfline}d" inventory.txt 
