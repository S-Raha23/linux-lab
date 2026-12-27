#!/bin/bash
# Checks Exercise 2: did you reorganise the messy folder correctly?
cd "$(dirname "$0")" || exit 1
pass=0; total=0
ok()  { total=$((total+1)); if eval "$1"; then echo "✅ $2"; pass=$((pass+1)); else echo "❌ $2"; fi; }
ok '[ -f messy/photos/holiday1.jpg ] && [ -f messy/photos/holiday2.jpg ] && ! ls messy/*.jpg >/dev/null 2>&1' "T1 both .jpg files are in photos/ (none left outside)"
ok '[ -f messy/docs/cv.pdf ] && [ -f messy/docs/marksheet.pdf ] && ! ls messy/*.pdf >/dev/null 2>&1'       "T2 both .pdf files are in docs/"
ok '[ -f messy/TODO.txt ] && [ ! -f messy/todo.txt ]'                                                     "T3 todo.txt renamed to TODO.txt"
ok '[ -f messy/docs/notes1.txt ] && [ -f messy/docs/notes2.txt ] && [ -f messy/notes10.txt ]'             "T4 notes1 + notes2 in docs/, notes10 stayed behind"
ok '[ -f messy/docs-backup/cv.pdf ] && [ -f messy/docs-backup/notes1.txt ] && [ -f messy/docs/cv.pdf ]'   "T5 docs-backup/ is a full copy and docs/ still exists"
ok '! ls messy/*.tmp >/dev/null 2>&1'                                                                     "T6 no .tmp files left"
ok '[ ! -e messy/empty-box ]'                                                                             "T7 empty-box removed"
ok '[ -f build/myapp/docs/old-draft.txt ] && [ ! -f messy/old-draft.txt ]'                                "T8 old-draft.txt moved into build/myapp/docs/"
echo "---"; echo "Score: $pass / $total"
