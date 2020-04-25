#!/bin/bash

# get file
if [[ -n $1 ]]; then
    echo "You did not put in a filename" >&2
    exit 1
fi

# initialize 
PREVLINE=""
CURRLINE=""

# loop
while read LINE 
do
    # operate on the current line
    CURRLINE=$LINE
    
    # if there is a match
    if [[ ${CURRLINE::3} == "###" ]]; then
        TEXT=${LINE:4}
        LENGTH=${#TEXT}

        # check if previous line contains a comment, if so
        # ignore operation
        if [[ ${PREVLINE::4} != "<!--" ]]; then

            # echo comment section
            FILLER=$(echo $TEXT | sed 's/[a-zA-Z0-9 ]/-/g' )
            echo "<!-- $FILLER -->"
            echo "<!-- $TEXT -->"
            echo "<!-- $FILLER -->"
            echo "$LINE"
        fi
    
    # if there is not a match
    # echo as normal
    else 
        echo "$LINE"
    fi

    # store this line as the previous line before next iteration
    PREVLINE=$LINE

done < $FILE