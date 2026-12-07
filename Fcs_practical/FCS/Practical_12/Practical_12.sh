#!/bin/bash
# Practical 12: Virtualization

# On the host computer (before creating the VM): check hardware virtualization support
grep -c -E "vmx|svm" /proc/cpuinfo

# Inside the guest operating system
lscpu | grep -E "Architecture|^CPU\(s\)|Model name|Hypervisor|Virtualization"
nproc
free -h
df -h / | head -n 2
