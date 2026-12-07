#!/bin/bash
# Practical 4: Basic and User Status Commands

# 1. User and identity
whoami
id
who -b
who -H
sudo whoami
su --help | head -n 6

# 2. System information
uname -a
uname -r
uname -m
hostname
hostname -I
uptime
uptime -p
free -h
tty

# 3. Date and calendar
date
date "+%d-%m-%Y %H:%M:%S"
cal
cal 12 2026

# 4. Help and history
man date
help pwd | head -n 6
history 6

# 5. reboot and clear (reboot is NOT executed; only its options are shown)
reboot --help 2>&1 | head -n 12
clear
