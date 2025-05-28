#!/bin/sh

NAME_OF_VACANCY="$1"
curl --get --silent "https://api.hh.ru/vacancies" --data-urlencode "text=${NAME_OF_VACANCY}" --data "per_page=20" --data "page=0" | jq '.' > hh.json
