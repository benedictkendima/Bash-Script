echo "enter directory:"
read DIRECTORY

echo "please enter filename you wish to store in $DIRECTORY"
read FILENAME

mkdir ./$DIRECTORY

touch ./$DIRECTORY/$FILENAME

echo "hello" >> ./$DIRECTORY/$FILENAME

cd $DIRECTORY

ls
