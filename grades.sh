#!/bin/bash
# decleare a variable for class scores
echo "please input class scores:"
read CLASS_SCORES

if [ $CLASS_SCORES -gt 70 ];
	then
		echo "A"
elif [ $CLASS_SCORES -gt 60 ];
then
        echo "B"
elif [ $CLASS_SCORES -gt 50 ];
then
        echo "C"
elif [ $CLASS_SCORES -gt 40 ];
then
        echo "D"
elif [ $CLASS_SCORES -gt 30 ];
then
        echo "E"
elif [ $CLASS_SCORES -lt 30 ];
then
        echo "F"

fi
