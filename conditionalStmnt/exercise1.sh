#!/bin/bash

#check if argument provided
#
if [[ -z "$1" ]]; then
	echo "ERROR: no argument found"
	exit 1 #  exit with status code non-zero to indicate error
fi

echo "your message: $1"
