#!/bin/sh

# Check for number of arguments
if [ $# -eq 2 ]; then
	writefile=$1
	writestr=$2
else
	echo "Arguments != 2"
	exit 1
fi

# Extract directory
writedir=$(dirname "$writefile")

# If needed, create directory and parent directories
mkdir -p "$writedir" || {
	echo "Directory could not be created"
	exit 1
}

# || means execute if previous command failed

if ! echo "$writestr" > "$writefile"; then
	echo "File could not be created"
	exit 1
fi
	
exit 0

