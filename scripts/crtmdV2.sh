#!/bin/bash

./crtmd.sh

username=$(gh repo view --json owner --jq '.owner.login')
reponame="$(git config --get remote.origin.url | rev | cut -d/ -f1 | rev | cut -d. -f1)"
echo "https://$username.github.io/$reponame/berichte/"
echo " "

./update.sh

