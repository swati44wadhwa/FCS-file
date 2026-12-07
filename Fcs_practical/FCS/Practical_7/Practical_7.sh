#!/bin/bash
# Practical 7: Version Control and Fundamental Git Operations

# Configure Git
git --version
git config --global user.name "Swati Wadhwa"
git config --global user.email "swati@swati-vm"
git config --global init.defaultBranch main
git config --global --list

# Create a repository
mkdir myproject
cd myproject
git init
ls -a
git status

# Create files, stage them
echo "# myproject" > README.md
printf '#include <stdio.h>\nint main()\n{\n    printf("Hello Git\\n");\n    return 0;\n}\n' > hello.c
git status
git add README.md
git status -s
git add .
git status

# Commit
git commit -m "Add README and hello program"
echo "// updated version" >> hello.c
git status -s
git diff
git commit -am "Update hello.c with a comment"
git status

# History
git log
git log --oneline
git show --stat HEAD
