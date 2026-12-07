#!/bin/bash
# Practical 6: Memory Management Commands and Allocation System Calls

# Memory commands
free -h
free -m
cat /proc/meminfo | head -n 8
vmstat
vmstat 1 4
vmstat -s | head -n 8

# sbrk() and malloc()
gcc Practical_6.c -o sbrk_demo
./sbrk_demo

# Memory allocation vs utilisation
gcc Practical_6_mem_usage.c -o mem_usage
./mem_usage

# Memory used by running processes
ps -o pid,vsz,rss,comm -u swati
ps -u swati -o pid,vsz,rss,%mem,comm --sort=-rss | head -n 6
