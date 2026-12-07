#!/bin/bash
# Practical 10: Cloud service models (IaaS, PaaS, SaaS)
# Part A (IaaS): Create VM 'cloud-lab' in Google Cloud Console
#   Compute Engine -> VM Instances -> Create Instance (Ubuntu Linux, small machine) -> SSH.
# Part B (PaaS): Google App Engine - deploy an app without managing servers.
# Part C (SaaS): Google Docs - create, save and share a document online.
#
# Commands run in the SSH terminal of the IaaS VM:
pwd
ls
mkdir cloudlab
cd cloudlab
echo "Hello Cloud" > test.txt
cat test.txt
