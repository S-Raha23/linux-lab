#!/bin/bash
# Task 4: prints the line count of every test input.
for f in tests/*.in; do
  wc -l "$f"
done