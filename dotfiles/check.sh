#!/bin/bash
# Linux Day 6 — dotfiles v1 checker. Opens a FRESH terminal-like shell (reads ~/.bashrc) and tests it.
D="${DOT:-$HOME/mastery/labs/linux-lab/dotfiles}"
RC="${RCFILE:-$HOME/.bashrc}"
pass=0; fail=0
ok()  { echo "  ✓ $1"; pass=$((pass+1)); }
bad() { echo "  ✗ $1"; fail=$((fail+1)); }
fresh() { HOME="${FAKEHOME:-$HOME}" bash --rcfile "$RC" -i -c "$1" 2>/dev/null; }

echo "1. ~/.bashrc loads your dotfiles"
grep -q "dotfiles/load.sh" "$RC" && ok "~/.bashrc has a line that sources dotfiles/load.sh" || bad "no line in ~/.bashrc that sources .../dotfiles/load.sh"

echo "2. Aliases (need 5+)"
names=$(grep -E "^[[:space:]]*alias [^=]+=" "$D/aliases" | sed -E 's/^[[:space:]]*alias ([^=]+)=.*/\1/')
n=$(echo "$names" | grep -c .)
[ "$n" -ge 5 ] && ok "$n aliases written" || bad "only $n aliases in aliases file"
for a in $names; do
  fresh "alias $a" >/dev/null && ok "new terminal knows '$a'" || bad "new terminal does not know '$a' (spaces around = ? missing quote?)"
done

echo "3. mkcd"
t=$(mktemp -d)
out=$(fresh "cd $t && mkcd x/y/z && pwd")
[ "$out" = "$t/x/y/z" ] && ok "mkcd x/y/z made the folders and moved into them" || bad "mkcd x/y/z → ended in '${out:-nothing}', expected $t/x/y/z"
rm -rf "$t"

echo "4. labday"
out=$(fresh "labday 05 && pwd")
[ "$out" = "$HOME/mastery/labs/linux-lab/day05" ] && ok "labday 05 → $out" || bad "labday 05 → '${out:-nothing}', expected ~/mastery/labs/linux-lab/day05"

echo "5. prompt"
ps=$(fresh 'echo "$PS1"')
echo "$ps" | grep -q '\\w' && ok "PS1 shows the current folder (\\w)" || bad "PS1 has no \\w"
grep -q "PS1=" "$D/prompt" && ok "PS1 set in the prompt file" || bad "prompt file does not set PS1"

echo "6. README"
for a in $names mkcd labday; do
  grep -q "\`$a\`" "$D/README.md" && ok "README explains \`$a\`" || bad "README has no row for \`$a\`"
done

echo
[ $fail -eq 0 ] && echo "PASS ($pass checks)" || echo "NOT YET: $fail failed, $pass passed"
