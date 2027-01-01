# linux-lab

My work from a 12-day Linux / command-line course, done on WSL Ubuntu. Not a product — a work log, one folder per lesson.

**Run a day's check:** `bash dayNN/check*.sh`
**Highlight:** [`dotfiles/`](dotfiles/) — my shell setup (aliases, functions, prompt), loaded from `~/.bashrc`.

| Day | Topic |
|---|---|
| 01 | terminal vs shell, `pwd` `ls` `cd` — treasure hunt through a folder "house" |
| 02 | `mkdir -p`, `cp -r`, `mv`, `rm`, absolute vs relative paths, globs |
| 03 | WSL's two filesystems, `/mnt/c` vs Linux side — measured speed test |
| 04 | reading files: `cat` `less` `head` `tail` `wc` `file`, `man` |
| 05 | permissions, `chmod` (symbolic + numeric), `sudo`, `apt` |
| 06 | environment variables, `export`, `PATH`, `~/.bashrc`, aliases vs functions → `dotfiles/` |
| 07 | pipes, redirection, `grep`, `find` — pulling errors out of a server log, finding uses of a function |
| 08 | shell scripts: arguments, exit codes, loops, quoting — `runtests.sh` compiles a C++ file and runs it on every test |
| 09 | processes and ports: `ps`, `ss`, `kill`, `curl -i` — freeing a taken port, finding a server on an unknown port |
| 10 | SSH: keys, `~/.ssh/config`, remote commands, `scp` both ways — and why SSH refuses a key with `644` permissions |
