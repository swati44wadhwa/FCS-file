#!/bin/bash
# Practical 9: GitHub Repository and Synchronising Local and Remote Repositories

# Remote (bare) repository, used instead of GitHub for local verification
git init --bare -b main remote/fcs-lab.git

# Local repository
git init -b main fcs-lab
cd fcs-lab
echo "# fcs-lab" > README.md
echo "Fundamentals of Computer Science - Lab repository" >> README.md
printf '#include <stdio.h>\nint main(){ printf("Hello\\n"); return 0; }\n' > hello.c
git add .
git commit -m "Initial commit"

# Connect to the remote and push
# For GitHub use: git remote add origin https://github.com/<user-name>/fcs-lab.git
git remote add origin ~/FCS_Lab/Program9/remote/fcs-lab.git
git remote -v
git push -u origin main

# Clone the remote, commit and push from the clone
cd ~/FCS_Lab/Program9
git clone remote/fcs-lab.git clone
cd clone
echo "Added from the second copy" >> README.md
git commit -am "Update README from clone"
git push

# Pull the change into the original repository
cd ~/FCS_Lab/Program9/fcs-lab
git status -sb
git pull
git log --oneline
cat README.md
git branch -a
