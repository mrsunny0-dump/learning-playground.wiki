# BASH

<!-- ------- -->
<!-- REGEX -->
<!-- ------- -->
### Regex Notes

A full list of regex commands:

**Standards**
- Globbing uses an entirely different (and overlapping) characters than regex.
- POSIX and BRE (basic regular expression) require metacharacters to be escaped with `\(` `\{`. 
- ERE (extended regular expression) does not.

**Strange Quirks**
- `grep` does not use the extended list of metacharacters, unless flagged with a `-E`
- `sed` does not use the extended list of metacharacters, unless flagged with a `-E`
- regex pattern extraction normally uses \( \), but can be avoided if using the extended list of characters with the -E flag
- awk and perl automatically use the extended list of regex metacharacters
- `[[:blank:]]` and its alternatives are called character classes

<!-- ------- -->
<!-- WebView -->
<!-- ------- -->
### If statements

**Syntax**

```bash
# overall structure
# note the spacing between brackets
if [[ $A == $B ]];
then
  echo "$A=$B"
fi

# string boolean, not that "" are necessary if containing line breaking spaces
if [[ "$A" == "$B" ]];

# boolean
if (( $A == $B ));

# negation
if ! [[ $A == $B ]];
```

**Ternary Checking**

```bash
# check if operation is true
[[ ]] && echo "is true"

# check if operation is false
[[ ]] || echo "is true"

# check if operation is true, then next operation is false, then next operation is true
# the exit code gets piped to the next operation
[[ ]] && [[ ]] || exit 1 || 
```

**File System Checking**

Exhaustive list of file system checking: http://tldp.org/LDP/Bash-Beginners-Guide/html/sect_07_01.html


```bash
# true if variable is unset
[[ -z $F ]]

# true if variable is set
[[ -n $F ]]

# true if file exists
[[ -a $F ]]

# true if file exists
[[ -f $F ]]

# true if directory exists
[[ -d $F ]]
```

**Regular Expression Comparison**

Note that regular expression in [[ ]] use extended sets of expressions, so no need to escape \+ \?, etc. Also, regular expression should not be quoted.

```bash
# directly use in regular expression
if [[ =~ REGEX ]]

# e.g.
if [[ "$LINE" =~ [[:blank:]] ]]
```

You can use array `$BASH_REMATCH` to identify parts that were matched in the regular expression

```bash
if [[ "$LINE" =~ (A.*)(B.*)(C.*) ]];
then
  echo "${BASH_REMATCH[@]}"
  echo "${BASH_REMATCH[1]}"
  echo "${BASH_REMATCH[2]}"
  echo "${BASH_REMATCH[#]}"
fi
```

**Weird Quirks**
- Space characters are not recognized in REGEX, such as \s or \t. Need to use `[[:blank:]]` or `[[:space:]]`
- 

<!-- ----------------------------------------------------------------- -->
<!-- Fun links -->
<!-- ----------------------------------------------------------------- -->
## Functions

### GREP

grep -E" for ERE, and "grep -G" for BRE (the default), and "grep -P" for Perl regexes.

### FIND

### AWK

### SED

<!-- ----------------------------------------------------------------- -->
<!-- Fun links -->
<!-- ----------------------------------------------------------------- -->
## Fun links

- Mac terminal cheatsheet - https://github.com/0nn0/terminal-mac-cheatsheet
- Bash cheatsheet: https://gist.github.com/LeCoupa/122b12050f5fb267e75f
- Fake hacking - http://hackertyper.com/ or https://hackertyper.net/
- Simple tutorial - https://www.learnenough.com/command-line-tutorial/basics#sec-cleaning_up
- Emacs game - `emacs -batch -l -dunnet`