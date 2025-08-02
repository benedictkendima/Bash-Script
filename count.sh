#!/bin/bash

COUNT=1

while [[ $COUNT -le 100 ]];
do
	echo "number $COUNT"
	COUNT=$((COUNT+1))
done
