#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 FILE"
    exit 1
fi

g++ "$1" -o prog && ./prog