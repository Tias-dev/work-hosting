#!/usr/bin/env bash

for file in main.out ordered.txt reverseOrdered.txt randomOrdered.txt; do
	if [[ ! -f $file ]]; then
		echo "No $file file found!"
		exit 1
	fi
done

