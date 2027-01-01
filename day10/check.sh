#!/bin/bash
# Day 10 check: reads your saved outputs and your SSH settings. Never prints a key.
cd "$(dirname "$0")" || exit 1
fail=0
ok() { echo "✅ $1"; }
no() { echo "❌ $1"; fail=1; }

grep -q "successfully authenticated" github.txt 2>/dev/null && ok "Task 1: GitHub greets you over SSH" || no "Task 1: github.txt needs GitHub's greeting (it comes out on 2>, not >)"
cfg=$(ssh -G practice 2>/dev/null)
echo "$cfg" | grep -Eqx "hostname (localhost|127\.0\.0\.1)" && ok "Task 2: 'practice' points to localhost" || no "Task 2: ~/.ssh/config needs Host practice with HostName localhost"
grep -Eqi '^[[:space:]]*User[[:space:]]+[^[:space:]]+' ~/.ssh/config 2>/dev/null && echo "$cfg" | grep -qx "user $(whoami)" && ok "Task 2: 'practice' logs in as you" || no "Task 2: the practice entry needs a User line with your Linux username"
grep -Eq '^(127\.0\.0\.1|::1) [0-9]+ (127\.0\.0\.1|::1) 22$' remote.txt 2>/dev/null && ok "Task 2: remote.txt was made through SSH" || no "Task 2: remote.txt needs the SSH_CONNECTION line (single quotes around the remote command)"
[ -s note.txt ] && cmp -s note.txt server/note.txt && ok "Task 3: note.txt uploaded" || no "Task 3: server/note.txt is missing or differs from note.txt"
cmp -s server/app.log downloaded.log && ok "Task 3: app.log downloaded" || no "Task 3: downloaded.log is missing or differs from server/app.log"
grep -q "UNPROTECTED PRIVATE KEY FILE" perm-error.txt 2>/dev/null && ok "Task 4: SSH refused the 644 key" || no "Task 4: perm-error.txt does not have the warning"
grep -qx "opened" perm-fixed.txt 2>/dev/null && ! grep -q "UNPROTECTED" perm-fixed.txt && ok "Task 4: same key works after chmod 600" || no "Task 4: perm-fixed.txt should say 'opened', with no warning"
[ "$(stat -c %a ~/.ssh/id_ed25519 2>/dev/null)" = 600 ] && ok "Your real private key is still 600" || no "Your real private key must be 600"
grep -rlq "PRIVATE KEY-----" . --exclude=check.sh && no "A private key is inside this folder: move it out before anything is pushed" || ok "No private key in this folder"
[ $fail = 0 ] && echo "🎉 all passed" || echo "not yet"
exit $fail
