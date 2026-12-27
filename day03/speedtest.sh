#!/bin/bash
# Day 3 speed test (written by your mentor; you only RUN it).
# Makes 10,000 empty files on the Linux side and on the Windows side,
# times how long `ls` takes in each place, then deletes both test folders.
N=10000
LINUX_DIR="$HOME/mastery/labs/linux-lab/day03/speed-linux"
WIN_DIR="/mnt/c/Users/soubh/linux-speedtest"

echo "Making $N files on the LINUX side ($LINUX_DIR) ..."
mkdir -p "$LINUX_DIR" && cd "$LINUX_DIR" && touch f{1..10000}
echo "Making $N files on the WINDOWS side ($WIN_DIR) ... (this part is slow, wait)"
mkdir -p "$WIN_DIR" && cd "$WIN_DIR" && touch f{1..10000}

echo; echo "== ls -l on the LINUX side =="
time (ls -l "$LINUX_DIR" > /dev/null)
echo; echo "== ls -l on the WINDOWS side =="
time (ls -l "$WIN_DIR" > /dev/null)

echo; echo "Cleaning up both test folders ..."
rm -r "$LINUX_DIR" "$WIN_DIR"
echo "Done. Compare the two 'real' lines above."
