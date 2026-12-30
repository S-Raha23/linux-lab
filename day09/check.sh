#!/bin/bash
# Day 9 check: looks at your saved outputs, and that nothing is left running.
cd "$(dirname "$0")" || exit 1
fail=0
ok() { echo "✅ $1"; }
no() { echo "❌ $1"; fail=1; }

grep -q "Hello from my own server" page.txt 2>/dev/null && ok "Task 1: page.txt has the page" || no "Task 1: page.txt is missing or is not the page"
grep -q "^HTTP.* 200" headers.txt 2>/dev/null && ok "Task 1: headers.txt shows 200" || no "Task 1: headers.txt needs curl -i output with status 200"
grep -q "^HTTP.* 404" missing.txt 2>/dev/null && ok "Task 1: missing.txt shows 404" || no "Task 1: missing.txt needs curl -i output with status 404"
grep -q "LISTEN.*:8000 .*pid=" owner.txt 2>/dev/null && ok "Task 2: owner.txt shows who owns port 8000" || no "Task 2: owner.txt needs the ss line for port 8000, with pid="
grep -q "Address already in use" port-error.txt 2>/dev/null && ok "Task 2: port-error.txt has the error" || no "Task 2: port-error.txt does not contain 'Address already in use'"
[ -z "$(ss -tlnH 'sport = :8000')" ] && ok "Task 2: port 8000 is free again" || no "Task 2: something is still using port 8000"
grep -q "TERM received" stubborn.log 2>/dev/null && ok "Task 3: tried the polite kill first" || no "Task 3: stubborn.sh never received a plain kill"
pgrep -f "^bash (.*/)?stubborn.sh" >/dev/null && no "Task 3: stubborn.sh is still running" || ok "Task 3: stubborn.sh is not running"
port=$(grep -o 'port=[0-9]*' mystery.txt 2>/dev/null | head -1 | cut -d= -f2)
word=$(printf 'day09-%s' "$port" | md5sum | cut -c1-8)
[ -n "$port" ] && grep -q "word=$word" mystery.txt && ok "Task 4: mystery server found" || no "Task 4: mystery.txt needs the mystery server's reply"
pgrep -f "^python3 (.*/)?mystery.py" >/dev/null && no "Task 4: mystery.py is still running" || ok "Task 4: mystery.py is not running"
[ $fail = 0 ] && echo "🎉 all passed" || echo "not yet"
exit $fail
