#!/bin/sh

echo '"name","count"' > hh_uniq_positions.csv

tail -n +2 ../ex03/hh_positions.csv | cut -d ',' -f3 | tr -d '"' | grep -v '^-$' | sort | uniq -c | awk  '{print "\""$2 "\"," $1}' | sort -t',' -k2nr >> hh_uniq_positions.csv