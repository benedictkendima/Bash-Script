#!/bin/bash

echo "input score:"
read USER_INPUT

# Check if input is empty
if [[ -z "$USER_INPUT" ]]; then
    echo "Error: No input provided"
fi

if [[ $USER_INPUT -ge 70 && $USER_INPUT -le 100 ]];
then
	echo "A"
elif [[ $USER_INPUT -ge 60 && $USER_INPUT -lt 70 ]];
then
	echo "B"
elif [[ $USER_INPUT -ge 50 && $USER_INPUT -lt 60 ]];
then    
        echo "C"
elif [[ $USER_INPUT -ge 40  && $USER_INPUT -lt 50 ]];
then    
        echo "D"
elif [[ $USER_INPUT -ge 30  && $USER_INPUT -lt 40 ]];
then    
        echo "E"
elif [[ $USER_INPUT -ge 0 && $USER_INPUT -lt 30 ]];
then    
        echo "F"
else
	echo "you're a useless student"
fi
