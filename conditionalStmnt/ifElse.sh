#!/bin/bash
#
#
#Syntax
#if condition; then
#	#command
#elif condition; then
#	#command
#else
#	#command
#fi
#
echo "enter you age"
read age

if [[ $age -lt 0 || $age -gt 110 ]]; then
	echo "invalid age"
elif [[ $age -lt 18 ]]; then
	echo "you are not eligible for voiting"
else
	echo "you are eligible for voling"
fi


<<comment
Some common type of test condition	
    -e FILE: True if FILE exists.
    -f FILE: True if FILE exists and is a regular file.
    -d FILE: True if FILE exists and is a directory.
    -s FILE: True if FILE exists and has a size greater than zero (is not empty).
    -r FILE: True if FILE exists and is readable.
    -w FILE: True if FILE exists and is writable.
    -x FILE: True if FILE exists and is executable.
    -L FILE: True if FILE exists and is a symbolic link.
comment

#example
#check file exists  and if dosent create one:
#
echo "enter file name"

read FILENAME
if [[ -f "$FILENAME" ]] ;then
	echo "$FILENAME is a regular file."
else
	echo "$FILENAME doesn't exists. Creating it ..."
	touch "$FILENAME"
	echo "$FILENAME is Created" 

fi

#string test: compare string 
<<comment
    STRING1 = STRING2: True if the strings are equal. Use == inside [[ ]] for equivalence.
    STRING1 != STRING2: True if the strings are not equal.
    -z STRING: True if the string is empty (has zero length).
    -n STRING: True if the string is not empty (has non-zero length).
comment

#ex
username="sudip"
echo "enter your name"
read name

if [[ -z "$name" ]]; then
	echo "input name is empty"
elif [[ "$name" == "$username" ]]; then
	echo "name matched!"
else 
	echo "name didnt match"
fi


<<comment 
Numeric test : compare numeric value

    NUM1 -eq NUM2: True if NUM1 is equal to NUM2.
    NUM1 -ne NUM2: True if NUM1 is not equal to NUM2.
    NUM1 -gt NUM2: True if NUM1 is greater than NUM2.
    NUM1 -ge NUM2: True if NUM1 is greater than or equal to NUM2.
    NUM1 -lt NUM2: True if NUM1 is less than NUM2.
    NUM1 -le NUM2: True if NUM1 is less than or equal to NUM2.
comment
#example
#
SCORE=95
PASS_THRESHOLD=70

if [[ "$SCORE" -ge "$PASS_THRESHOLD" ]]; then
    echo "Passed with a score of $SCORE."
fi

if [[ "$SCORE" -eq 100 ]]; then
    echo "Perfect score!" # This will not be printed
fi
#Logical Operators
#&& : AND
#|| : OR
#!  : NOT




































