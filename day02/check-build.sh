#!/bin/bash
# Checks Exercise 1: did you build the myapp tree from the drawing?
cd "$(dirname "$0")/build" || exit 1
pass=0; total=0
chk() { total=$((total+1)); if [ $1 "$2" ]; then echo "✅ $2"; pass=$((pass+1)); else echo "❌ missing: $2"; fi; }
chk -f myapp/README.md
chk -d myapp/src
chk -f myapp/src/main.cpp
chk -d myapp/src/utils
chk -f myapp/src/utils/math.cpp
chk -d myapp/tests
chk -f myapp/tests/test_main.cpp
chk -d myapp/docs
echo "---"; echo "Score: $pass / $total"
