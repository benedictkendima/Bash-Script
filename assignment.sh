echo "welcome to Dummies frog school"
echo "TYPE: '-help' for commands"

while $SHOULD_EXECUTE;
do
	echo "frogs score"
	read SCORE

if [[ $SCORE =~ ^[+-]?[0-9]+$ ]];
then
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
 	echo "you're a useless student"
else
	echo "score must be between 0-100"
fi

elif [[ $SCORE == "-help-" ]];
then
       	echo "AVAILABLE COMMANDS:"
	echo "-help: displays help menu"
	echo "exit: to terminate programe"

elif [[ $SCORE == "exit" ]];
then
	echo "Goodbye!"
	SHOULD_EXECUTE=false
else
	echo "invalid params: type '-help' to view available commands"
fi
done
