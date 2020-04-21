#!/bin/bash

function create_and_clone() {
    FILENAME=$1
    PATHNAME=${FILENAME%.md}
    PATHNAME=${PATHNAME,,}

    # run commands to create directory and clone
    echo "Creating directory name ${PATHNAME} and copying ${FILENAME} to it"
    echo

    # run commands
    mkdir $PATHNAME
    cp $FILENAME $PATHNAME/

}

# loop through all files
for FILE in ./*
do
    # check if it is a file
    if [[ -f $FILE ]]
    then
        # extract base name
        # and ignore all underscores
        BASENAME=$(basename $FILE)
        if [[ ${BASENAME:0:1} != '_' ]]
        then 
            create_and_clone $BASENAME
        fi
    fi
done