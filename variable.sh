#! /bin/bash
# This is a comment

<<comment
This is a multiline comment
This is a multiline comment
This is a multiline comment
comment


# Variables

name="Sudip"
age=23

echo "My name is $name and I am $age years old."

unset age
echo "My name is $name and I am $age years old."

EMPTY_VAR=
echo "The variable is empty: [$EMPTY_VAR]" # Output: The variable is empty: []


#Accessing variable
#$var_name
#${var_name}
#example:
#
NUMBER=5
echo "The number is ${NUMBER}0" # Output: The number is 50 use{}
echo "The number is $NUMBER0" # Output: The number is nothing, since NUMBER0 is not define

#ex
#
first_name="sudip"
last_name="khadka"
full_name="$first_name $last_name"

echo "$full_name"

##Variable Scope
#local
#
#local variable_name=value
#
#Global
#
#
#command Substitution
#1. Using backticks (``)
#2. Using ${...}
#
#ex:
current_date=$(date)
echo current_date

#capturing list of file in dir
files=$(ls)
echo "files in current dir are:$files"


#arguments/ positional parameter
#Positional parameters are variables that store the arguments passed to a script or function.

#   $0: The name of the script itself.
#    $1, $2, $3, ...: The first, second, third, and subsequent arguments passed to the script or function.
#    $#: The number of arguments passed to the script or function.
#    $*: A string containing all the arguments, separated by spaces.
#    $@: An array containing all the arguments.

echo "script name:$0"
echo "first arg: $1"
echo "second are: $2"
echo "Number of arguments: $#"
echo "All arguments (string): $*"
echo "All arguments (array): $@"

# run~ ./script arg1 arg2 
#
#Other Special Variables

#   $?: The exit status of the last executed command. A value of 0 indicates success, while any other value indicates an error.
#    $$: The process ID (PID) of the current script.
#    $!: The PID of the last background process.
#    $_: The last argument of the previous comman



