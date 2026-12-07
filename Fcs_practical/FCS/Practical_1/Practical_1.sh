#!/bin/bash
# Practical 1: Linux, GCC, Time Stamping and Makefile

# 1. Verify installation
cat /etc/os-release | head -n 4
lsb_release -a
uname -a

# Configuration and customisation
sudo apt update
sudo apt install build-essential
echo "alias lt='ls -lht'" >> ~/.bashrc
echo "alias c='clear'" >> ~/.bashrc

# 2. GCC
gcc --version
gcc -v

# 3. Compile and run
gcc Practical_1.c
./a.out
gcc Practical_1.c -o hello
gcc -Wall Practical_1.c -o hello
./hello

# 4. Time stamping
touch notes.txt
stat notes.txt
touch -a -t 202401151030.45 notes.txt
touch -m -t 202402201845.10 notes.txt
stat notes.txt | grep -E "Access: 2|Modify|Change"
ls -l notes.txt

# 5. Makefile (run inside makefile_project/)
cd makefile_project
make
./calc_app
make
touch calc.c
make
make clean
