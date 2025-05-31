#!/bin/sh

head -n 1 ../ex02/hh_sorted.csv > hh_positions.csv
tail -n +2 ../ex02/hh_sorted.csv | while IFS= read -r line; do
    every_line=$(echo "$line" | awk -F',' '
        BEGIN {OFS=","}
        {
            name_content = substr($3, 2, length($3) - 2)
            name_part =""
            if (name_content ~ /[Jj]unior/){
                name_part = name_part "Junior"
            }
            if (name_content ~ /[Mm]iddle/){
                if(name_part != "") name_part = name_part "/"
                name_part = name_part "Middle"
            }
            if (name_content ~/[Ss]enior/){
                if(name_part != "") name_part = name_part "/"
                name_part = name_part "Senior"
            }
            if (name_part == ""){
                $3 = "\"-\""
            }else{
                $3 = "\""name_part"\""
            }
            $1=$1;print
        }'
    )
    echo "$every_line" >> hh_positions.csv
done