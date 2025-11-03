#!/bin/bash
#break and continue
#break: skip rest of iteration
#continue: skip current iteration
#
#


for i in {1..10}; do
    if [ $i -eq 3 ]; then
        continue
    fi

    if [ $i -eq 7 ]; then
        break
    fi

    echo "Number: $i"
done
echo "iteration skipped 3 and stopped at 7 with out printing it
