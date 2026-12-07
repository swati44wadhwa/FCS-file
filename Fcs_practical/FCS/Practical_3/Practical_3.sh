#!/bin/bash
# Practical 3: Directory-oriented Commands

# pwd
pwd
pwd -P
pwd -L

# mkdir
mkdir College
mkdir -v Sem1 Sem2
mkdir -p College/CSE/Year1/Labs
mkdir -m 700 Private
ls -l
ls -R College

# cd
cd College/CSE
pwd
cd Year1/Labs
pwd
cd ../..
pwd
cd /home
pwd
cd
pwd

# rmdir
cd ~/FCS_Lab/Program3
touch College/CSE/Year1/Labs/lab1.txt
rmdir College            # fails: directory not empty
rmdir -v Sem1 Sem2
mkdir -p x/y/z
rmdir -pv x/y/z
ls
