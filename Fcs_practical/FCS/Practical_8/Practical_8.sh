#!/bin/bash
# Practical 8: Basic Linux Command-Line Operations

# 1. Navigation
pwd
ls -l
mkdir -p project/{src,docs,bin}
cd project
pwd
ls
cd src
pwd
cd ../..
pwd

# 2. File management
cd project
touch docs/notes.txt
cp docs/readme.txt docs/readme.bak
mv docs/readme.bak bin/
ls -l docs bin
rm bin/readme.bak
find . -type f
find . -name "*.c"
file src/main.c docs/readme.txt

# 3. Viewing files
cat docs/students.txt
head -n 2 docs/students.txt
tail -n 2 docs/students.txt
wc docs/students.txt
sort docs/students.txt
grep -n "Swati" docs/students.txt

# 4. Command help
man ls
ls --help | head -n 8
help cd | head -n 4
whatis grep
type cd
type ls
