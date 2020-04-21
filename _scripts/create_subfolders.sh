#!/bin/bash

function create_and_clone() {
    FILENAME=$1
    PATHNAME=${FILENAME%.md}
    PATHNAME=${PATHNAME,,}

    # run commands to create directory and clone
    echo "Creating directory name ${PATHNAME} and copying ${FILENAME} to it"
    echo

    # run commands
    mkdir $PATHNAME 2> /dev/null
    if [[ $? == "0" ]]; then
        cp $FILENAME $PATHNAME/
    fi
s
    # remove original file
    mkdir _temp 2>/dev/null
    if [[ $? == "0" ]]; then
        mv $FILENAME $PATHNAME/
    fi
    
    # create _Sidebar.d and _Footer.md
    touch "${PATHNAME}/_Sidebar.md"
    touch "${PATHNAME}/_Footer.md"

}

# loop through all files
for FILE in ./*
do
    # check if it is a file
    if [[ -f $FILE ]]
    then
        # extract base name
        # and ignore all underscores, and home.md file
        BASENAME=$(basename $FILE)
        if [[ ${BASENAME:0:1} != '_' && ${BASENAME} != "Home.md" ]]
        then 
            create_and_clone $BASENAME
        fi
    fi
done