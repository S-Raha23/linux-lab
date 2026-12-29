#!/bin/bash
# Day 7 check: compares fingerprints of your output files with the right ones.
cd "$(dirname "$0")" || exit 1
fail=0
h() { sed 's#^\./##' "$1" | sed 's/^ *//' | LC_ALL=C sort | md5sum | cut -c1-12; }
t() { # label file fingerprint
  if [ ! -s "$2" ]; then echo "❌ $1: $2 is missing or empty"; fail=1
  elif [ "$(h "$2")" = "$3" ]; then echo "✅ $1: $2"
  else echo "❌ $1: $2 has $(wc -l < "$2") lines, but not the right ones"; fail=1; fi
}
t "app.log untouched" app.log 5d64a03af3bd
t "Task 1 " errors.txt e197f827211c
t "Task 2a" uses.txt afaa929fce50
t "Task 2b" cpp-files.txt 1e2780e5c280
t "Task 3 " top3.txt d5acf6febf36
t "Task 4a" ok.txt 333e359f3b19
t "Task 4b" problems.txt e583a53f52fd
if [ -f play.log ] && [ ! -s play.log ]; then echo "✅ Task 5a: play.log is empty (0 bytes)"; else echo "❌ Task 5a: play.log missing or not emptied"; fail=1; fi
if [ "$(wc -w 2>/dev/null < why.txt)" -ge 4 ] 2>/dev/null; then echo "✅ Task 5b: why.txt written"; else echo "❌ Task 5b: why.txt missing or too short"; fail=1; fi
[ $fail = 0 ] && echo "🎉 all passed" || echo "not yet"
exit $fail
