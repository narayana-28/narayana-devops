#!/bin/bash

echo "enter file name:"
read file

head -n -3 "$file" > temp.txt

mv temp.txt "$file"

echo "Last 3 lines deleted."

