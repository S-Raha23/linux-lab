#!/bin/bash
# Grades answers.txt. Run with:  bash check.sh
cd "$(dirname "$0")"
[ -f answers.txt ] || { echo "answers.txt not found — create it in day05/ first"; exit 1; }
declare -A want=( [H1]=diary.txt [H2]=shared.txt [H3]=run_me.sh,team_tool.sh [H4]=vault [H5]=no )
score=0
for k in H1 H2 H3 H4 H5; do
  got=$(grep -m1 "^$k=" answers.txt | cut -d= -f2 | tr -d ' /\r')
  [ "$k" = H3 ] && got=$(echo "$got" | tr ',' '\n' | sort | paste -sd,)
  if [ "$got" = "${want[$k]}" ]; then echo "$k ✓"; score=$((score+1)); else echo "$k ✗  (you wrote: '${got:-nothing}')"; fi
done
echo "score: $score/5"
