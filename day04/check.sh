#!/bin/bash
# Checks answers.txt without revealing the answers.
cd "$(dirname "$0")"
hashes=(db0dfcb54cd46208 c5220b3c4266890f 2289b221b39605c3 d1068beeb96a6a79 df877645404747cb)
score=0
for i in 1 2 3 4 5; do
  given=$(grep "^Q$i=" answers.txt | cut -d= -f2- | tr 'A-Z' 'a-z' | tr -d ' \r')
  h=$(printf "%s" "$given" | sha256sum | cut -c1-16)
  if [ "$h" = "${hashes[$((i-1))]}" ]; then echo "Q$i ✓"; score=$((score+1)); else echo "Q$i ✗  (you wrote: '$given')"; fi
done
echo "Score: $score / 5"
