#!/bin/bash
# Practical 5: fork(), exec(), wait()

gcc Practical_5.c -o fork_demo
./fork_demo
./fork_demo

gcc Practical_5_wait.c -o wait_demo
./wait_demo

gcc Practical_5_exec.c -o exec_demo
./exec_demo

# Zombie process
gcc Practical_5_zombie.c -o zombie
./zombie & sleep 1; ps -o pid,ppid,stat,comm -C zombie; wait
pstree -p $$ | head -n 3
