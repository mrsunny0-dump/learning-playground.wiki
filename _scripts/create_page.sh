#!/bin/bash

# get filename
PAGENAME=$1
if [[ -z $PAGENAME ]]; then
    echo "You did not put in a page name" >&2
    exit 1
fi

FOLDERNAME=${1,,}

# check if folder name already exists
if [[ -d  $FOLDERNAME ]]; then
    echo "Page name already exists" >&2
    exit 1
fi

# create directory and touch files
mkdir "$FOLDERNAME"
touch "${FOLDERNAME}/${PAGENAME}.md"
touch "${FOLDERNAME}/_Sidebar.md"
touch "${FOLDERNAME}/_Footer.md"