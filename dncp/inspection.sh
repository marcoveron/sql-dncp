#!/bin/bash

declare -a arr=("main.csv" "awards.csv" "awards_suppliers.csv" "parties.csv")

if [ -z "$1" ]; then
  echo "Please indicate the year as an argument when executing this script..." >&2
  exit 1;
fi


for i in "${arr[@]}"
do
	file="data/$1/$i"
	echo -e "\nInfo for the file: $file" 
	echo -e "\nTotal columns:"
	head -1 "$file" | tr ',' '\n' | wc -l
	echo -e "\nTotal rows:"
	total_rows=$(wc -l < "$file")
	echo $(( total_rows - 1 ))
	echo -e "\nEncoding:" 
	file "$file"
	echo -e "\nImportant columns:"
	head -1 "$file" | tr "," "\n" | grep -E '(_id_|_id$|id$)'
done

