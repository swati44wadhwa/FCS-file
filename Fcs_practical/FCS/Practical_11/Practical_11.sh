#!/bin/bash
# Practical 11: Cloud-based Virtual Machine and Basic Linux Operations

# Connect to the VM from the local computer (replace the IP address)
# chmod 400 swati-key.pem
# ssh -i swati-key.pem ubuntu@<public-ip-address>

# Commands run on the VM
lsb_release -d
uname -r
nproc
free -h
df -h /
whoami
date

# Package management and file operations
sudo apt-get update
sudo apt-get install -y tree
mkdir cloud_test
cd cloud_test
echo "Hello from the cloud virtual machine" > hello.txt
cat hello.txt
cp hello.txt copy.txt
ls -l
cd ..
tree cloud_test

# Process monitoring
ps -u swati -o pid,ppid,user,%cpu,%mem,comm --sort=-%mem | head -n 6
sleep 100 & ps -o pid,stat,comm -C sleep; kill $!; sleep 0.3; ps -o pid,stat,comm -C sleep
