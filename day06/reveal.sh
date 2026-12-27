#!/bin/bash
# Linux Day 6 — prints YOUR answers next to what really happens.
cd "$(dirname "$0")"
line() { grep "^$1 =" answers.txt | sed "s/^$1 = *//"; }
empty=0
for k in W1 W2 W3 P1 P2 P3 P4; do [ -z "$(line $k)" ] && empty=1; done
if [ $empty = 1 ]; then echo "⚠ answers.txt still has empty lines (did you save with Ctrl+S?)"; echo; fi

echo "════ P1 — does a NEW terminal see an exported variable? ════"
echo "  you said : $(line P1)"
export X=5
echo "  this shell after 'export X=5'   : X=[$X]"
# env -i starts a brand-new bash that did NOT come from this one — like opening terminal B
echo "  brand-new unrelated shell       : X=[$(env -i HOME="$HOME" bash -c 'echo $X')]"
echo

echo "════ P2 — a plain variable vs an exported one, seen by a CHILD ════"
echo "  you said : $(line P2)"
Y=7
echo "  Y=7 (no export)  → child prints : [$(bash -c 'echo $Y')]"
export Y
echo "  after export Y   → child prints : [$(bash -c 'echo $Y')]"
echo

echo "════ P3 — where does a command live? ════"
echo "  you said : $(line P3)"
echo "  which ls → $(which ls)"
echo "  type cd  → $(type cd)"
echo "  type ls  → $(type -a ls | head -1)   (in your own terminal it says 'aliased to ls --color=auto')"
echo

echo "════ P4 — edit ~/.bashrc, use it in the SAME terminal ════"
echo "  you said : $(line P4)"
fake=$(mktemp)                       # a pretend .bashrc, so your real one is not touched
echo "alias hi='echo hello from my alias'" >> "$fake"
shopt -s expand_aliases
echo "  file saved, nothing else done   : $(type hi 2>&1)"
source "$fake"
echo "  after 'source' of that file     : $(type hi 2>&1)"
rm -f "$fake"
echo
echo "Warm-up W1–W3: the mentor grades these from answers.txt."
