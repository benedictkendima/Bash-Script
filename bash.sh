#!/bin/bash

# Initialize filename variable
filename=""

# Keep prompting until a valid .sh filename is entered
while [ -z "$filename" ] || [ ${#filename} -le 3 ] || [[ ! "$filename" =~ \.sh$ ]]; do
    read -p "Enter a filename: " filename
    if [ -z "$filename" ] || [ ${#filename} -le 3 ] || [[ ! "$filename" =~ \.sh$ ]]; then
        echo "Please enter a valid input"
    fi
done

# Check if file exists and copy it
if [ -f "$filename" ]; then
    echo "Processing file: $filename"
    cp "$filename" "$filename.bak"
    echo "Success: File $filename backed up as $filename.bak"
else
    echo "Error: File $filename does not exist"
    exit 1
fi
