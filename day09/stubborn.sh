#!/bin/bash
# A program that ignores a polite "please stop" (plain kill).
cd "$(dirname "$0")" || exit 1
trap 'echo "stubborn: I got your kill. Not stopping."; echo "TERM received" >> stubborn.log' TERM
echo "stubborn: running"
while true; do sleep 1; done
