#!/bin/bash

# Check for -help option
if [[ "$1" == "-help" ]]; then
    echo "Usage: $0 [-help]"
    echo "  -help: Display this help message"
    exit 0
fi

echo "welcome to frog high school:"
echo "type "-help" to display available commands"

# Loop until user types 'exit'
while true; do
    echo "input scores:"
    read USER_INPUT


# Check if user wants to exit
if [[ "$USER_INPUT" == "exit" ]]; then
    echo "goodbye"
    exit 0
fi

# Check if input is empty
if [[ -z "$USER_INPUT" ]]; then
    echo "Error: No input provided"
    exit 1
fi

# Check if input is a non-negative integer
if [[ ! $USER_INPUT =~ ^[0-9]+$ ]]; then
    echo "Error: Input must be a non-negative number"
    exit 1
fi

# Convert to integer and check range (0-100)
score=$USER_INPUT
if [[ $score -gt 100 ]]; then
    echo "Error: Score must be between 0 and 100"
    exit 1
fi

# Assign grade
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
done
