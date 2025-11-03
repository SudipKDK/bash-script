#!/bin/bash
#
#while loop : repeating until a condition is false
#
#while condition
#do 
#	#command
#done
#
#!/bin/bash

count=1
echo "Counting to 5 using a while loop:"

while [ "$count" -le 5 ] # Condition: 'count' is less than or equal to 5
do
    echo "Current count: $count"
    count=$((count + 1)) # Increment the counter
done

echo "Finished counting."


# reading input line by line
#
 #!/bin/bash

# File that contains list of servers (one per line)
SERVER_LIST="servers.txt"

# Check if the file exists
if [ ! -f "$SERVER_LIST" ]; then
    echo "Error: File '$SERVER_LIST' not found!"
    exit 1
fi

echo "Reading server list from $SERVER_LIST..."

# Read each line (server name) from the file
while read -r server; do
    # Skip empty lines
    if [ -z "$server" ]; then
        continue
    fi

    echo "Connecting to $server..."
    # Simulate checking the connection (just for example)
    sleep 1
    echo "Connected to $server."
done < "$SERVER_LIST"

echo "All servers processed!"



#until condition
#example
#waiting for process to finish 
count=1

until [ $count -gt 5 ]
do
    echo "Count is: $count"
    ((count++))
done

echo "Loop finished."

