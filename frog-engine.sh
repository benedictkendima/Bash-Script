#!/bin/bash
echo "what is the name of your car"
read car
echo "welcome frog"
echo "AVAILABLE COMMANDS"
echo "start: to start engine"
echo "stop: to stop engine" 
echo "exit: to terminate"
echo "-help: to show command"

SHOULD_EXECUTE=true
ENGINE_IS_ON=false

while $SHOULD_EXECUTE;
do

echo "enter command"
read COMMAND

if [[ $COMMAND == "start" && $ENGINE_IS_ON == false ]];
then
	echo "starting Engine"
	echo "engine is now ON"
	echo "how to drive vehicle"
	echo "D: to drive"
	echo "R: to reverse"
	echo "P: to pack"
elif [[ $COMMAND == "start" && $ENGINE_IS_ON == true ]];
then
	echo "Already is Already ON"
elif [[ $COMMAND == "stop" && $ENGINE_IS_ON == true ]];
then
	echo "stopping engine"
	echo "engine is now OFF"

	ENGINE_IS_ON=false

elif [[ $COMMAND == "stop" && $ENGINE_IS_ON == false ]];
then
	echo "Alredy off"
elif [[ "$COMMAND" == "D" && $ENGINE_IS_ON ]];
then
	echo "frog is driving"
elif [[ $COMMAND == "-help" ]];
then
	echo "AVAILABLE COMMANDS"
	echo "start: to start engine"
	echo "stop: to stop engine" 
	echo "exit: to terminate"
	echo "-help: to show command"
elif [[ $COMMAND == "exit" ]];
then
	echo "Goodbye"
	break
	SHOULD_EXECUTE
else 
	echo "invalid command"
fi
done

