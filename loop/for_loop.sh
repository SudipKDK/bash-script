#!/bin/bash
#
<<comment
for var_name in item1 item 2 ...
do
	#command
done
comment


for fruit in apple banana orange mango
do 
	echo "$fruit"
done

#iteration over file in current dir
#
for file in *.txt
do 	
	if [ -f "$file" ]; then 
		echo "found text file: $file"
		line_count=$(wc -l < "$file")
		echo " it has $line_count lines."
	else
		echo " no .txt file found"
	fi
done


# for loop with numeric sequence : C-sytle
#syntax
#for (( initializer; condition; increment/decrement ))
#do
#	#command
#done
#
#!/bin/bash

echo "Counting from 1 to 5"

for (( i=1; i<=5; i++ ))
do
    echo "Current count: $i"
done

echo "Finished counting."

#Example:

#archiving files modified in the last 24 hr
#
ARCHIVE_DIR="backup_$(date +%y%m%d)"
mkdir -p "$ARCHIVE_DIR"

echo "archiving file modified in last 24 hours tp $ARCHIVE_DIR/"

for file_to_archive in $(find . -maxdepth 1 -mtime -1 -type f) 
	# '-mtime -1' means files modified less than 1 day ago.
	# '-type f' ensures we only pick regular files, not directories.
do
	#ensure file_to_archive is not empty 
	if [ -n "$file_to_archive" ] && [ -f "$file_to_archive" ]; then 
		echo "Archiving: $file_to_archive"
		cp "$file_to_archive" "$ARCHIVE_DIR/"
	fi
done

echo "archive complete"

ls -l "$ARCHIVE_DIR"



























