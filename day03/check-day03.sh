#!/bin/bash
# Day 3 checker (written by your mentor). Run: ./check-day03.sh
D="$HOME/mastery/labs/linux-lab/day03"; pass=0; total=3
ok(){ echo "  ✅ $1"; pass=$((pass+1)); }; no(){ echo "  ❌ $1"; }
echo "Task 1: from-windows.txt copied from Windows Downloads into day03/"
[ -f "$D/from-windows.txt" ] && grep -qi "hello from windows" "$D/from-windows.txt" && ok "found, and it contains 'hello from windows'" || no "day03/from-windows.txt missing or has the wrong text"
echo "Task 2: the original is still in Windows Downloads (you used cp, not mv)"
[ -f /mnt/c/Users/soubh/Downloads/from-windows.txt ] && ok "original still there" || no "original gone from Downloads — did you use mv?"
echo "Task 3: where-am-i.txt has the Linux path of your Windows Downloads folder"
[ -f "$D/where-am-i.txt" ] && grep -qx "/mnt/c/Users/soubh/Downloads/\?" "$D/where-am-i.txt" && ok "correct path" || no "where-am-i.txt missing, or its one line is not the right path"
echo; echo "Score: $pass / $total"
