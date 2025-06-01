#!/bin/sh

base_file="../ex03/hh_positions.csv"
header=$(head -n 1 "$base_file")
tail -n +2 "$base_file" | while IFS= read -r line; do
    date=$(echo "$line" | cut -d',' -f2 | cut -c 2-11)
    final_file="${date}.csv"
    if [ ! -f "$final_file" ]; 
        then echo "$header" > "$final_file" 
    fi
    echo "$line" >> "$final_file"
done