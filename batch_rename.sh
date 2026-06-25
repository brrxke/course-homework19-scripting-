#!/bin/bash

date=$(date + "%Y-%m-%d")

for file in *.txt; do 
    [-e "$file"] || {echo "отсутсвуют файлы .txt в текущей директории"; break;}
    base="${file%.txt}"
    mv "$file" "${base}_${date}.txt"
    echo "Переименован: $file -> "${base}_${date}.txt"
done
