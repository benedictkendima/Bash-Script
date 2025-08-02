#!/bin/bash

SUM_OF_EVEN=0
SUM_OF_ODD=0

for number in {1..10};
do
	if (($number % 2 == 0));
	then
	 SUM_OF_EVEN=$((SUM_OF_EVEN + number))
	else
	 SUM_OF_ODD=$((SUM_OF_ODD + number))
	fi
done

echo "Total Even: $SUM_OF_EVEN"
echo "total Odd: $SUM_OF_ODD"
