#!/bin/sh

# Check number of arguments
if [ $# -eq 2 ]; then
	filesdir=$1
	searchstr=$2
else
	echo "Number of arguments != 2"
	exit 1
fi

# Check path exists
if [ ! -d "$filesdir" ]; then
	echo "Directory $filesdir does not exist"
	exit 1
fi

# The number of files are X and the number of matching lines are Y
number_of_files=$(find "$filesdir" -type f | wc -l)
number_of_matching_lines=$(grep -R "$searchstr" "$filesdir" | wc -l) 

echo "The number of files are $number_of_files and the number of matching lines are $number_of_matching_lines"
exit 0
