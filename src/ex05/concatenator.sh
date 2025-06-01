#!/bin/sh

final_file="hh_concatenated.csv"
header=$(head -n 1 "$(ls *.csv | head -n 1)")
echo "$header" > "$final_file"

for file in $(ls *.csv | grep -v "$final_file"); do
    tail -n +2 "$file" >> "$final_file"
done