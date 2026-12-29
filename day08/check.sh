#!/bin/bash
# Day 8 check: runs your scripts on copies of the files and looks at output and exit codes.
cd "$(dirname "$0")" || exit 1
fail=0
ok() { echo "✅ $1"; }
no() { echo "❌ $1"; fail=1; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp -r ./*.cpp tests "$tmp"/
for s in run.sh runtests.sh spaces.sh; do [ -f "$s" ] && cp "$s" "$tmp"/; done
here=$PWD
cd "$tmp" || exit 1

if [ ! -s run.sh ]; then no "Task 1: run.sh is missing or empty"; else
  out=$(echo "2 5 6" | timeout 20 bash run.sh good.cpp 2>/dev/null); c=$?
  [ $c = 0 ] && [[ "$out" == *11* ]] && ok "Task 1: compiles and runs good.cpp" || no "Task 1: 'run.sh good.cpp' should print the sum and exit 0 (exit code was $c)"
  timeout 20 bash run.sh </dev/null >/dev/null 2>&1; [ $? = 1 ] && ok "Task 1: no file name -> exit code 1" || no "Task 1: with no file name it should exit with code 1"
  cp good.cpp "my sum.cpp"
  out=$(echo "2 5 6" | timeout 20 bash run.sh "my sum.cpp" 2>/dev/null); [[ "$out" == *11* ]] && ok "Task 1: file name with a space works" || no "Task 1: fails on a file called 'my sum.cpp' (quotes?)"
fi

if [ ! -s runtests.sh ]; then no "Task 2/3: runtests.sh is missing or empty"; else
  out=$(timeout 30 bash runtests.sh good.cpp 2>/dev/null </dev/null); c=$?
  p=$(grep -c PASS <<<"$out"); f=$(grep -c FAIL <<<"$out")
  [ "$p" = 3 ] && [ "$f" = 0 ] && ok "Task 2: good.cpp -> 3 PASS" || no "Task 2: good.cpp should give 3 PASS, 0 FAIL (got $p PASS, $f FAIL)"
  [ $c = 0 ] && ok "Task 3: good.cpp -> exit code 0" || no "Task 3: good.cpp should exit 0 (got $c)"
  out=$(timeout 30 bash runtests.sh bad.cpp 2>/dev/null </dev/null); c=$?
  p=$(grep -c PASS <<<"$out"); f=$(grep -c FAIL <<<"$out")
  [ "$p" = 2 ] && [ "$f" = 1 ] && ok "Task 2: bad.cpp -> 2 PASS, 1 FAIL" || no "Task 2: bad.cpp should give 2 PASS, 1 FAIL (got $p PASS, $f FAIL)"
  [ $c = 1 ] && ok "Task 3: bad.cpp -> exit code 1" || no "Task 3: bad.cpp should exit 1 (got $c)"
  out=$(timeout 30 bash runtests.sh broken.cpp 2>/dev/null </dev/null); c=$?
  [ $c != 0 ] && ! grep -qE 'PASS|FAIL' <<<"$out" && ok "Task 3: broken.cpp -> stops before the tests" || no "Task 3: when compiling fails, stop with exit 1 and run no tests"
fi

if [ "$(bash spaces.sh 2>/dev/null | grep -c 'tests/')" = 3 ] && bash spaces.sh >/dev/null 2>&1; then ok "Task 4: spaces.sh handles all 3 files"; else no "Task 4: spaces.sh still breaks on 'big numbers.in'"; fi
if grep -q "No such file" "$here/space-error.txt" 2>/dev/null; then ok "Task 4: space-error.txt saved"; else no "Task 4: space-error.txt missing or has no error in it"; fi
[ $fail = 0 ] && echo "🎉 all passed" || echo "not yet"
exit $fail
