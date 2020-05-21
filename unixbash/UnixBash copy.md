## Fun links
Bash cheatsheet: https://gist.github.com/LeCoupa/122b12050f5fb267e75f

[hackertyper.com](https://hackertyper.net/)
http://hackertyper.com/

(mac) terminal cheatsheet - https://github.com/0nn0/terminal-mac-cheatsheet

https://www.learnenough.com/command-line-tutorial/basics#sec-cleaning_up

emacs -batch -l -dunnet 

## User Defaults

## If case statements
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

if [[ =~ regular expresion]]

NOTE THE SPACING

if ! [[ =~ regular expresion]]

## Idioms
Note, when working with files, default to using `"$X"` when expanding file variables 

<!-- ----------- -->
<!-- Echo -->
<!-- ----------- -->
### Echo

-e for tabs and special escape characters
-n for no new line

\e[49m is normal background color
\e[41m is red background

<!-- ----------- -->
<!-- While loops -->
<!-- ----------- -->
### While loops
```bash
while read LINE
do
  echo $LINE
done < "$FILE"
```

```bash
cat "$FILE" | 
while read LINE
do
  echo $LINE
done
```

READING TABS AND SPACES

Need to specify -r flag and IFS seperator to be spaces

```bash
cat "$FILE" | 
while IFS= read -r LINE
do
  echo $LINE
done
```

Use continue if you want to catch an error in the while loop

<!-- -------- -->
<!-- Checking -->
<!-- -------- -->
### Checking
Check internal field seperator
```bash
set | grep ^IFS
```

Math operations
```bash
let A=2*100
[[ $? ]] || exit 1 

let B=1203*faoefha
[[ $? ]] || exit 1 
```

Variables exists
```bash
[[ -n $1 ]] || echo "Your variable does not exists"; exit 1 
```

```bash
sort -nh -k1,1 | uniq | sort -k
```

```
git status | grep "" | wc -[cwl]
```
### File parsing

**Removing leading prefixes or trailing suffixes**
```bash
FILE="/home/vivek/lighttpd.tar.gz"
basename "$FILE"
f="$(basename -- $FILE)" # = lighttpd.tar.gz
echo "$f"

echo ${FILE##*/} # = lighttpd.tar.gz

## another example ##
url="https://www.cyberciti.biz/files/mastering-vi-vim.pdf"
echo "${url##*/}" mastering-vi-vim.pdf

# cut off the first parent branch
echo "${url#*/}" # /www.cyberciti.biz/files/mastering-vi-vim.pdf

# going backwards
echo ${FILE%.*} #  /home/vivek/lighttpd.tar
```

### Growing an Array

Even if the array isn't declared, expand and grow an array in a new array ()

```bash
for i in {1..5}
do
  ARRAY=("${ARRAY[@]}" $i)
done
```

Getting files in placing in an array; however, this method is not recommended

```bash
FILES=($(ls *.txt))
```

### User Defaults

**Shifting**
```bash
while [[ $# != 0 ]]
do
  case $1 in
    a) 
      # if this requires an argument
      [[ -e $2 ]] || exit 1
      ARG=$2
      shift
      ;;
    b) ;;
    c) ;;
  esac
  shift
done
```

**Getopts**

keywords
- `getopts abc OPTION`
- `$OPTARG`
- `OPTIND`

```bash
while getopts abc: OPTION
do
    case $OPTION in 
        a) ;;
        b) ;;
        c) echo $OPTARG ;;
    esac
done

shift "$(( OPTIND - 1 ))"

echo $1
```

**Getopt**
: requires field

:: optional param

--long name,other

```bash
opts=(getopt -o a::b:cde --long file::,name:,help -- "@")
eval set -- "$opts"
```

<!-- ----------------------------------------------------------------- -->
<!-- ----------------------------------------------------------------- -->
<!-- ----------------------------------------------------------------- -->

## AWK

Syntax

```bash
awk '/REGEX/ {}'

awk '$1 ~ /REGEX/ {}'

# set the field seperator first, then split and match
# the regex cannot be done without the field seperator first,
# rather than initializing in the BEGIN{}
awk -F, '$1 !~ /REGEX/ {}'

awk 'BEGIN{} {} END{}'

awk -F, 'BEGIN{} {} END{}'

# quote the field seperator
awk 'BEGIN{FS=","} {} END{}'

# perform a bash script in awk
awk 'BEGIN{FS=","} {
  system("")
} END{}'

# commenting
awk 'BEGIN{FS=","} {
  # 
} END{}'


# using a local variable in an awk script
# note that awk is in single quotes, and is not escaping the variable
# this is useful for getopts arguments passing for input parameters

awk -v D="$DIVIDER" -v L=...'
BEGIN {
    COUNT=0
}
{
    COUNT+=$5
}
END {
    print COUNT/D
}
'

```

```bash
awk -F, \
'
[$1] ~ /REGEX/
BEGIN{
  # CODE, happens only once at the beginning
}

{# CODE, occurs per line}

END{
  # CODE, happens only at the end of the program, good for summaries
}' < file
```

8 keywords, you do not need to use $, if so, they will expand to the value underlying them

So $NF, if NF=4, turns to $4, which is the last field in the data

[Global Parameters](https://www.thegeekstuff.com/2010/01/8-powerful-awk-built-in-variables-fs-ofs-rs-ors-nr-nf-filename-fnr/)
1. FS = field seperator, can also use -F ":" instead as command argument
2. OFS = output field seperator
3. RS = record seperator, determines what is a new row (\n)
4. ORS = output record seperator
5. NR = number of records, rows
6. NF = number of fields, columns
7. FILENAME = name of the input file
8. FNR = number of records relative to the input file (if doing multiple files at once)

### Conditions
```bash
{
  if (condition) {
    commands
  }
  else {
    commands
  }
}
```

## SED

Great tutorial on sed: https://www.tutorialspoint.com/unix/unix-regular-expressions.htm

supress printing each line using `-n`, and p will print only selections. use `-e` to chain multiple commands

Always use the -E flag (or -r) to guarantee use of extended regular expression.

Because sed can't see tabs '\s' or '\t' need to use [[:blank:]] since, but captures any spaces

q is to exit, if there is a match and that is an error. `//q#`

-n suppress output unless p is specified in script

```bash
# lines
sed 'X,$[pd]' $file # $ is the last line
sed '/REGEX/,/REGEX/d' $file # range of lines between regex
sed '/REGEX/,/REGEX/!d' $file # range of lines NOT between regex
sed '/REGEX/,/REGEX/{ 
  s/REGEX/[substitution]/g
  s/REGEX/[substitution]/g
  s/REGEX/[substitution]/g
  ... # as many as needed
}

# deleting
sed '/REGEX/d' $file
sed '/REGEX/1d' $file # reverse the deletion on the regex file

# change
sed '/REGEX/c change this entire ilne' $file

# quit, exit status is X after q
sed '/REGEX/qX ' $file

# inserting above or below
sed '/REGEX/ [ai] [substitution]' $file

# regex substitution
sed '/REGEX/  s/REGEX/[substitution]/[pg]' $file

# capture groups. needs the -r or -E (similar to grep) flag
sed -r '/REGEX/  s/(REGEX)/[\1\2\3]/[pg]' $file

# performing system operations
sed '/REGEX/e ...;' $file
sed '/REGEX/e echo "EOW";' $file # this will act like an insert

# updating
sed -i.backup '' $file # will keep a copy of $file.backup
```

RULES
- For `s//&` use & as what was captured

Character Classes
- `[[:space:]]`
- `[[:blank:]]`
- `[[:alnum:]]`
- `[[:alpha:]]`
- `[[:digit:]]`
- `\d` doesn't work
- `\w` works

Adding a new line at end of file
```bash
sed -i -e '$a\' file
```

Tabs are not seen, must use bash string literal syntax
```bash
sed $'s/\t//g' file.txt 
```

## GREP

`grep -P` uses perl REGEX, which can see tabs \t
`grep -E` uses extended REGEX, however, \t is unknown

or use `$(printf '\t')` or `$'\t'`

This is also true for sed

not a problem for awk

```bash
# using variables, need double quotes
ls -l $LOCATION | grep -E "^[^d].*${EXTENSION}"

# if variable holds any characters that can be interpreted, use the -F command for literal
var="..."
grep -F "$var"
```

## STAT

## PRINTF

printf %4s "$LINENUMBER" = sets the numbering 


<!-- ----------------------------------------------------------------- -->
<!-- ----------------------------------------------------------------- -->
<!-- ----------------------------------------------------------------- -->
## Passing variables from functions

```bash
function a() {}
function a {}
a() {}

function a() {
  # return a variable, and return as $?, but unlike exit
  return 100

  # use local
  # this does not overwrite the original out-of-scope variable that is called
  local NAME=$1

}

echo $?

```

## Difference between () and $()

$() calls a subshell and outputs the STDOUT to a variable
() collects whatever is inside and forms an array, each element can be indexed. Indexing beings at 1
${ARRAY[0]}
${!ARRAY[@]}
${#ARRAY[@]}
${#ARRAY[0]}

Note that arrays need spacing and no delimiters

```bash
ARRAY=(one two three)

echo "${!ARRAY[@]}" # 0 1 2, creates another array to loop through
echo "${#ARRAY[@]}"
echo "${#ARRAY[0]}"
```


## Batch processing
Note that space after the brace, and no space on the last but delimited with ; this will output all the STDOUT from the {} in a single stream.
```bash
{ echo aoihfe;} > "FEWOI"
```

## Conditionals (almost like ternary operations)
Do a command if the condition is true
```bash
[[ ]] && echo "will execute if true"
```

Do a command if the condition is false
```bash
[[ ]] || echo "will execute if false"
``` 

These operations can be chained, just follow the exist status, 0 meaning true and anything other meaning false

```bash
[[ "test" ]] || "will run if false" && "will run if true" || "will run if false"
```

## Grouping commands

Operating commands in sequence. IO flows from one operation to the next
```bash
(echo "I found all these PNGs:"; find . -iname "*.png"; echo "Within this bunch of files:"; ls > PNGs.txt)
```

Globbing operations, all operations are added up and then send to the output in on STDOUT
```bash
{ echo "I found all these PNGs:"; find . -iname "*.png"; echo "Within this bunch of files:"; ls; } > PNGs.txt
```

## Brace expansion and distribution

```bash
echo {1..3}{1..9}

# this will produce 1{1..9}, then 2{1..9}, then 3{1..9}
# 11 12 13 14 15 16 17 18 19 21 22 23 24 25 26 27 28 29 31 32 33 34 35 36 37 38 39
```


## Brace Expansion (A..B)
To hold value from a brace expansion, use the array command `()` (note the difference from the subshell command when redirecting to a variable is that it does not need a $ to expand the subshell, `()` strictly means array)

```bash
A=({1..10})
echo A
# 1, 2, 3, ...
```

And then use this value by expanding
```bash
# note that @ is needed if you are looping through
echo "${A[@]}"
```

```bash
for i in "${A[@]}"

# OR

for i in {1..10}
```

Doing a loop with a multiline input requires an echo with "" to preserve internal spacing and newline operations

https://www.claudiokuenzler.com/blog/762/bash-multi-line-output-saved-one-line-variable

## Checking arithmetic operations idiom
Check value is string if you want to know if the operation contains a string for an artithmetic operation, or it might fail because of bad type conversion

```bash
# note the space after let and no spaces after the operations
let A=$1*$2
if [[ $? != 0 ]];
then
  echo "This operation failed because there is a string in that operation
fi
```

## Globbing
[[ ]] can also do globbing patterns (Different from REGEX)
? any single character
* any span of character
[] inclusion list
{} comma separated range {1,2,3,4}
[!] excluding (not, must be in bracket even if single character)
[:lower:]
[:upper:]
[:digit:]
[:alnum:]
[:space:] - any white space character


## UID commands
ps
whoami (root)
UID (0)

ps -ef | all proceses using standard syntax

# REGEX
Interactive tutorial: https://regexone.com/

Great resource for online practice: https://www.learnshell.org/

Go difference bewteen `[ ]` and `[[ ]]` https://stackoverflow.com/questions/3427872/whats-the-difference-between-and-in-bash

bash cheat sheet: https://devhints.io/bash

Difference between `set` `declare` `export` and `ENV` = https://superuser.com/questions/821094/what-is-the-difference-between-set-env-declare-and-export-when-setting-a-varia

type -a finds what type of command the function is
builtins have an `info` command
all else uses the macro `man` command

## Regex on strings

Regex can be performed directly in string comparison, and matches can be extracted using the `BASH_REMATCH` key word

```bash
pat='[^0-9]+([0-9]+)'
s='I am a string with some digits 1024'
[[ $s =~ $pat ]] # $pat must be unquoted
echo "${BASH_REMATCH[0]}"
echo "${BASH_REMATCH[1]}"
```

Note that the REGEX matching parameter shouldn't be in double quotes!!!

```bash
if [[ $LINE =~ [[:blank:]]+ ]]; then
```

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

colors

```bash
echo -e -n "\e[41mHELLO\e[49m"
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
- -b FILE - True if the FILE exists and is a block special file.
- -c FILE - True if the FILE exists and is a special character file.
- -d FILE - True if the FILE exists and is a directory.
- -e FILE - True if the FILE exists and is a file, regardless of type (node, directory, socket, etc.).
- -f FILE - True if the FILE exists and is a regular file (not a directory or device).
- -G FILE - True if the FILE exists and has the same group as the user running the command.
- -h FILE - True if the FILE exists and is a symbolic link.
- -g FILE - True if the FILE exists and has set-group-id (sgid) flag set.
- -k FILE - True if the FILE exists and has a sticky bit flag set.
- -L FILE - True if the FILE exists and is a symbolic link.
- -O FILE - True if the FILE exists and is owned by the user running the command.
- -p FILE - True if the FILE exists and is a pipe.
- -r FILE - True if the FILE exists and is readable.
- -S FILE - True if the FILE exists and is socket.
- -s FILE - True if the FILE exists and has nonzero size.
- -u FILE - True if the exists and set-user-id (suid) flag is set.
- -w FILE - True if the FILE exists and is writable.
- -x FILE - True if the FILE exists and is executable.

## Strings

[[ ]] String comparison, you don't need to quote variables,
but typically try to put double quotation marks typically for consistency 

-z = is empty is true
-n = is empty is false

You can test if a value is a string or number

```bash
# Note that the regular expression isn't quoted
[[ $1 =~ [a-zA-Z] ]] && echo "This is a string"
```

For string comparison, the operations less than or equal to <= or >= do not exists for `[[ ]]`, but exists as -le -ge for `[ ]`. But, to avoid this hassle, use arithmetic comparison

```bash
(( $A <= $B ))
```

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
#note the use of no $ for variables after the declaration, and no space between operations. Also note that there needs to be no spaces between operations. As an added not, it will catch if a string operation will fail
let 
let A=$1*$2

# note the space between parantheses
(( )) 

# this is an old way, and can be confusing with builtin test []
# probably don't use it
$[]

# need to be used in command substitutaion
# spaces around math operand!
# $(expr A+B), since expr is being used as a sub-shell command
# use of $ is still needed, in this case in the subshell
# note that in some instances like * need to be escpaed as \*
# this can catch whether or not the input failed because it's not an integer
expr
DATA=$(expr 100+200)
DATA=$(expr 100 \* 200)

# floating point number calculations
# needs to be piped into
bc 
```

## Redirection
< is ananolmous
meaning `wc -l < file.txt` is different than `wc -l file.txt`, the first is anonymous, similar to `cat file.txt | wc -l`

## Exit Status

## SED
- a text = append after a line
- d = delete
- i text = append before a line
- p = print
- q = quit
- s/regex/replacement/flags

options 
- n = disable automatic printing
- e = runs a specific script
- r = extended options

& command is useful to append before or after a found text in s operations

\$ number of last line in sed

a and i are entirely different operations than s

a/i can be run as `'N i <LINE TO BE ADDED>'`
whereas doing it with regular expressions `/REGEX/i ADD` does not have the possibility of specifycing which line number

s `Ns/REGEX/REPLACEMENT/COMMAND' has the option of specifying which lines `N` for the replacement


### Options
$ is the last of the line
1,N is the line number of 1 to N

Multiple part option logic
```
sed '1d;$d' file.txt
```

N! means to not do this for that particular line

### d command

### i and a command
[Good tutorial](https://www.thegeekstuff.com/2009/11/unix-sed-tutorial-append-insert-replace-and-count-file-lines/)

```bash
Syntax:

sed 'ADDRESS a\
	Line which you want to append' filename

sed '/PATTERN/ a\
	Line which you want to append' filename
```

NOTE: you cannot specify a line number and regex at the same time
NOTE: escape i or a with an ending `\`

### s command
You can use & to find the entire string that was replaced in the regex


NOTE: You can combine regex and line numbering together

with -r flag, you can capture elements with the () and \1 \2 \0 <- entire line
or & which is what was replaced

If you don't want to use the -r flag, the () have to be escaped with `\(` and `\)`

Note that \0 and & represent the same thing when using ()

## Using GNUPLOT
https://www.howtoinstall.me/ubuntu/18-04/gnuplot/

Tutorial on inline scripting: https://gist.github.com/darencard/ffc850949a53ff578260c8b7d3881f28

```bash
sudo apt update
sudo apt install gnuplot
```

Tutorial

http://zenonharley.com/gnuplot/cli/2015/06/29/graphing-data-from-the-command-line.html

sudo apt-get install gnuplot

Plotting data
```bash
gnuplot -e "set terminal dumb; plot [-5:5] sin(x)"
```

Printing from stdout
```bash
awk '{print $2}' < fake-data.csv | gnuplot -persist -e "set terminal dumb; plot '-'"
```