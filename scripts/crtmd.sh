#!/usr/bin/env bash

name="Samuel Hintringer"
reponame="$(git config --get remote.origin.url | rev | cut -d/ -f1 | rev | cut -d. -f1)"

cd /workspaces/$reponame/berichte

#Berichtname
bericht=$(date +"%y%m%d")

if [[ -f $bericht.md ]]; then
    echo "file already exists"
    exit -1 
fi


#Bericht
cat << EOF > $bericht.md
# Arbeitsbericht

- Name: $name
- Fach: ITSE
- Gruppe: 1
- Datum: $(date +"%d.%m.%Y")
- Klasse: 3AHITS
- Aufgaben: $1
- Source: $2
EOF

#Bilderordner
#cd img
#mkdir $bericht 2>/dev/null   