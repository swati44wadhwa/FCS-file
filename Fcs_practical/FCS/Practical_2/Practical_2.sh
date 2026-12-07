#!/bin/bash
# Practical 2: Basic Linux Commands

# 1. Navigation
ls
ls -l
ls -a
ls -lh Documents
ls -R
ls -lt
pwd
cd Documents
pwd
cd ..
cd -
cd ~
cd -

# 2. File manipulation
cp -v notes.txt notes_backup.txt
cp -rv Documents Documents_copy
mv -v temp.txt Music/
mv -v notes_backup.txt backup.txt
rm -v backup.txt
rm -rv Documents_copy

# 3. Viewing
cat Documents/linux.txt
cat -n notes.txt
head -n 3 Documents/long.txt
tail -n 3 Documents/long.txt
less Documents/long.txt

# 4. whereis, whatis, which
whereis ls
whereis -b gcc
whereis -m ls
whatis ls cp mv
which cat
