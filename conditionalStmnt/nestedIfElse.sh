#!/bin/bash
# If_else inside If else

#!/bin/bash

echo "Enter a number:"
read num

if [[ $num -gt 0 ]]; then
    echo "The number is positive."

    if (( $num % 2 == 0 )); then # use ((.. )) for arthematic operation as they only work inside it
        echo "It is even."
    else
        echo "It is odd."
    fi

elif [[ $num -lt 0 ]]; then
    echo "The number is negative."

    if (( $num % 2 == 0 )); then
        echo "It is even."
    else
        echo "It is odd."
    fi

else
    echo "The number is zero."
fi

echo "Enter your age: "
read age
echo "Are you a citizen (yes/no): "
read citizen

if [[ $age -ge 18 ]]; then
    if [[ $citizen == "yes" ]]; then
        echo "You are eligible to vote."
    else
        echo "You are not eligible to vote (citizenship required)."
    fi
else
    echo "You are not eligible to vote (underage)."
fi

