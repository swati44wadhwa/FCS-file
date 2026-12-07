#!/bin/bash
# Practical 13: Analysing System Performance

# 1. top (batch mode) with a busy background process
yes > /dev/null & sleep 2; top -b -n 1 -w 100 -u swati | head -n 14; kill %1

# 2. htop
sudo apt install htop
htop

# 3. vmstat
vmstat 1 5
vmstat -a 1 2

# 4. iostat
sudo apt install sysstat
iostat -c
dd if=/dev/zero of=big.tmp bs=1M count=300 oflag=dsync 2>/dev/null & iostat -d -k 1 3; wait; rm big.tmp

# 5. free
free -h
free -m -t
ps -u swati -o pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 5
