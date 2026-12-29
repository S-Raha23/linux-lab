#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 FILE"
    exit 1
fi

g++ "$1" -o prog || exit 1

failed=0

for f in tests/*.in; do
    ./prog < "$f" > my.txt

    if diff -q my.txt "${f%.in}.out" > /dev/null; then
        echo "PASS $f"
    else
        echo "FAIL $f"
        failed=1
    fi
done

exit "$failed"