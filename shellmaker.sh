echo "please enter directory name:"
read DIRECTORY

#validate directory name

echo "please enter filename you wish to store in $DIRECTORY"
read FILENAME

# Initialize filename variable
filename=""

# Keep prompting until a non-empty filename is entered
while [ -z "$filename" ]; do
    read -p "Enter a filename: " filename
    if [ -z "$filename" ]; then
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

mkdir ./$DIRECTORY

touch ./$DIRECTORY/$FILENAME

echo "hello" >> ./$DIRECTORY/$FILENAME

cd $DIRECTORY

ls
