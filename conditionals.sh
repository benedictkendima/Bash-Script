# declear a variable for lucky number
echo "please input lucky number:"
read LUCKY_NUMBER

if [ $LUCKY_NUMBER == 7 ];
then
	echo "free lunch"
elif [ $LUCKY_NUMBER == 5 ]; 
then
	echo "almost lucky"
else
	echo "not your lucky day"
fi
