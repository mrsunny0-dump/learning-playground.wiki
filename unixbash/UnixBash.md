## Fun links
Bash cheatsheet: https://gist.github.com/LeCoupa/122b12050f5fb267e75f

[hackertyper.com](https://hackertyper.net/)
http://hackertyper.com/

(mac) terminal cheatsheet - https://github.com/0nn0/terminal-mac-cheatsheet

https://www.learnenough.com/command-line-tutorial/basics#sec-cleaning_up

emacs -batch -l -dunnet 

# If case statements
http://tldp.org/LDP/Bash-Beginners-Guide/html/sect_07_01.html


- [ -a FILE ]	True if FILE exists.
- [ -b FILE ]	True if FILE exists and is a block-special file.
- [ -c FILE ]	True if FILE exists and is a character-special file.
- [ -d FILE ]	True if FILE exists and is a directory.
- [ -e FILE ]	True if FILE exists.
- [ -f FILE ]	True if FILE exists and is a regular file.
- [ -g FILE ]	True if FILE exists and its SGID bit is set.
- [ -h FILE ]	True if FILE exists and is a symbolic link.
- [ -k FILE ]	True if FILE exists and its sticky bit is set.
- [ -p FILE ]	True if FILE exists and is a named pipe (FIFO).
- [ -r FILE ]	True if FILE exists and is readable.
- [ -s FILE ]	True if FILE exists and has a size greater than zero.
- [ -t FD ]	True if file descriptor FD is open and refers to a terminal.
- [ -u FILE ]	True if FILE exists and its SUID (set user ID) bit is set.
- [ -w FILE ]	True if FILE exists and is writable.
- [ -x FILE ]	True if FILE exists and is executable.
- [ -O FILE ]	True if FILE exists and is owned by the effective user ID.
- [ -G FILE ]	True if FILE exists and is owned by the effective group ID.
- [ -L FILE ]	True if FILE exists and is a symbolic link.
- [ -N FILE ]	True if FILE exists and has been modified since it was last read.
- [ -S FILE ]	True if FILE exists and is a socket.

# REGEX
Interactive tutorial: https://regexone.com/

Great resource for online practice: https://www.learnshell.org/

Go difference bewteen `[ ]` and `[[ ]]` https://stackoverflow.com/questions/3427872/whats-the-difference-between-and-in-bash

bash cheat sheet: https://devhints.io/bash

Difference between `set` `declare` `export` and `ENV` = https://superuser.com/questions/821094/what-is-the-difference-between-set-env-declare-and-export-when-setting-a-varia

type -a finds what type of command the function is
builtins have an `info` command
all else uses the macro `man` command

## Declaring variables

## Optional parameter handling
```bash
# l requires a parameter argument
./command.sh -v -l [S] -s
```

```bash
# l needs a parameter argument, s and v do not
while getopts vl:s OPTION
do 
    case ${OPTION} in
        v)
            VERBOSE="true"
            log "Verbose mode on"
            # echo "Optional argument for v is: ${OPTARG}"
            ;;
        l)
            LENGTH="${OPTARG}"
            log "Length of password ${LENGTH}"
            ;;
        s) 
            USE_SPECIAL_CHARACTER="true"
            # echo "Optional argument for s is: ${OPTARG}"
            ;;
        ?)
            usage
            ;;
    esac
done
```

Reading in option arguments and then taking in command line arguments
```bash
# parse options
while getopts ":f:hx" opt; do
  case $opt in
    f) foo="$OPTARG" ;;
    h) echo "$0 [-h] [-f FOO] [-x] FILE..."; exit;;
    x) set -x ;;
    \?) echo "Invalid option: -$OPTARG" >&2 ;;
  esac
done

# shift so that $@, $1, etc. refer to the non-option arguments
shift "$((OPTIND-1))"
```


Taking all parameters as optional arguments
```bash
while [ $# -gt 0 ] ; do
  case $1 in
    -s | --state) S="$2" ;;
    -u | --user) U="$2" ;;
    -a | --aarg) A="$2" ;;
    -b | --barg) B="$2" ;;

  esac
  shift
done
```


## Numeric 
```bash
A="3"
B="6"
TOTAL=$(( A + B ))
echo $TOTAL
```

```bash
# numeric arguments
# note that no $A and $B are needed, the variables are expanded in (( ))
A="3"
B="6"
TOTAL=$(( A + B ))
echo $TOTAL

NUM="1"
echo $(( ++NUM ))

# use let or exp
let NUM=2
echo $(( ++NUM ))

NUM=$(expr 2 + 3)
echo $NUM
```

## Documentation
```cmd
function usage() {
    echo "USAGE ${0} [-vs] [-l LENGTH]" >&2
    echo "Generate random password"
    echo "  -l LENGTH   specify the password length."
    echo "  -s          Append a special character to password."
    echo "  -v          Increase verbosity."
    exit 1
}
```

## Checking operations
If commands are being done in BASH or in subshells, constantly check 
$? if correct, if not, exit and pipe the STDERR >&2

## Command line arguments
For command line arguments, you do not need $1, since 1..N are treated as variables with {}.
```bash
${1:-1}
```

## Echo
echo -e for backslask escate

```bash
echo "1\t2\t3" # "1\t2\t3"
echo -e "1\t2\t3" # "1  2   3"
```

## Cut
```bash
DATA='1,2,3,4,5'
# always quote delimiters to avoid any interpretation
echo -e $DATA | cut -d ',' -f 2
```

longer delimiters need 
```bash
@'DELIMITER' # expansion
```

## Escape characters in variables
```bash
DATA="\n\n\n\n"
echo -e ${DATA@Q}
```

## Grep
grep -v inverts a find, this can help remove headers

removing header files
```bash
cat data.csv | grep -v '^Header' | grep -v '^HEADEER2'
cat data.csv | grep -v '^Header' | grep -v '^HEADEER2'

cat data.csv | grep -v '^Header' | grep -E -v '^(HEADER1|HEADEER2)'
```

-A #
-B # number of lines before and after search, this helps with query specific parts and neighboring strings

## Cut, Awk ; Grep, Sed
Cut is to Awk
as Grep is to Sed

## AWK
NF is the number of frields, you can also use it as a field declarater
```bash
awk -F ':' '{print $(NF - 1)}' data.csv
```

## Sort
sort -n base on numeric, not numbers as string
sort -r reverse
sort -h human numeric sort, like M K and G for sizes
sort -u if unique

## Uniq
lines have to be sorted for it to work

## du
du -h (human readable)

# Commands to know
- echo
  - n = do not append a new line
- du
  - -h = human readable
- find
  - -name (not single dash)
  - -type f d
  - -maxdepth (must be one of the first arguments, since it prioritizes the search method)
  - -mtime +50
  - -atime (when the file was accessed)
  - -size +5M
- grep
  - -v = invert
  - -i = no case
  - -E = extended
  - -c = count
- sort
  - -n = numeric sorting
  - -u = unique, but use uniq to get more detailed info
  - -r = reverse
  - -h = human readable nuermic sort, specifically for file size
  - use white space separator
  - t = what field speartor
  - k = third fiedl
- uniq
  - -c count (then go back to sort to sort counts)
- wc 
  - output = lines, word, characters and the file specified
  - -l = lines
  - -c = character count
- head
- cat
- tail
- shuff
- fold

- awk
- sed

# Keywords
- getopts
- #1...
- UID
- RANDOM
- sha256sum

## [[ ]] flags
-b FILE - True if the FILE exists and is a block special file.
-c FILE - True if the FILE exists and is a special character file.
-d FILE - True if the FILE exists and is a directory.
-e FILE - True if the FILE exists and is a file, regardless of type (node, directory, socket, etc.).
-f FILE - True if the FILE exists and is a regular file (not a directory or device).
-G FILE - True if the FILE exists and has the same group as the user running the command.
-h FILE - True if the FILE exists and is a symbolic link.
-g FILE - True if the FILE exists and has set-group-id (sgid) flag set.
-k FILE - True if the FILE exists and has a sticky bit flag set.
-L FILE - True if the FILE exists and is a symbolic link.
-O FILE - True if the FILE exists and is owned by the user running the command.
-p FILE - True if the FILE exists and is a pipe.
-r FILE - True if the FILE exists and is readable.
-S FILE - True if the FILE exists and is socket.
-s FILE - True if the FILE exists and has nonzero size.
-u FILE - True if the exists and set-user-id (suid) flag is set.
-w FILE - True if the FILE exists and is writable.
-x FILE - True if the FILE exists and is executable.

## While Read command
```bash
while read url
do
  curl "$url" >> everywebpage_combined.html
done < list_of_urls.txt
```

```bash
while read -r LINE; do echo $LINE; done < tempfile
```

## Echoing
Must quote variables in bash if there are new lines, as new lines are not understood without the quotes
```bash
echo "$msgs"
```

Use the -e command to re-introduce special characters into the output
```bash
echo -e '\t'
```

## Sed
```bash
sed 's/pattern/replace/flag'
# flag = g will replace any occurance per line
```

sed -i.extension = backup files and autoreplace

create your own delimiter symbol to reduce coding noise

echo '/home/user/' | sed 's#home#new/substitution/string#'

you can change the / delimiter in sed to use instead

multiple sed commands, use the -e option with each command

## Set
```bash
set
```

typing in set alone shows all defined variables, use grep to see what's up.

## Math
```bash
#note the use o fno $ for variables after the declaration, and no space between operations
let 

# note the space between parantheses
(( )) 

# this is an old way, and can be confusing with builtin test []
$[]

# need to be used in command substitutaion
# spaces around math operand!
# $(exp A + B), since expr is being used as a sub-shell command
expr

# floating point number calculations
# needs to be piped into
bc 
```

## Redirection
< is ananolmous
meaning `wc -l < file.txt` is different than `wc -l file.txt`, the first is anonymous, similar to `cat file.txt | wc -l`

## Exit Status