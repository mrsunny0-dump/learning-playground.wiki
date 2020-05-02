# BASH

<!-- ----- -->
<!-- REGEX -->
<!-- ----- -->
## Regex Notes

https://en.wikipedia.org/wiki/Regular_expression#Syntax

A full list of regex commands:

**Standards**
- Globbing uses an entirely different (and overlapping) characters than regex.
- POSIX and BRE (basic regular expression) require metacharacters to be escaped with `\(` `\{`. 
- Perl standard, many coding languages adopt the Perl standard, which is basically ERE
- ERE (extended regular expression) does not.

**Extended**
- Require the `-E` extension
- `?`, `+` and `|`
- Metacharacters do not need to be escaped, such as `{}` or `()`

**Spacing**
- `[[:space:]]` = any horizontal spacing, such as tabs and space 
- `[[:blank:]]` = any horizontal and vertical spacing, such as tabs and newlines
- `\s` = horizontal spacing
- ` ` = horizontal spacing 

**Character Classes**

Note that character classes are in single quotes, but to use, require double brackets to be used in the character range `[]`. Note that these character classes are POSIX compliant, which means most regex interpreters use them, and they do not have the added hassle of escape characters.

For example

```bash
# searchs for a alum followed by ab
[[:alum:]ab]

# searches for uppercase letters following, as well as the original abc
[[:upper:]abc]
```

| POSIX      | Non-standard | Perl/Tcl | ASCII                               | Description                                |
|------------|--------------|----------|-------------------------------------|--------------------------------------------|
|            | [:ascii:]    |          | [\x00-\x7F]                         | ASCII characters                           |
| [:alnum:]  |              |          | [A-Za-z0-9]                         | Alphanumeric characters                    |
|            | [:word:]     | \w       | [A-Za-z0-9_]                        | Alphanumeric characters plus "_"           |
|            |              | \W       | [^A-Za-z0-9_]                       | Non-word characters                        |
| [:alpha:]  |              |          | [A-Za-z]                            | Alphabetic characters                      |
| [:blank:]  |              |          | [ \t]                               | Space and tab                              |
|            |              | \b       | (?<=\W)(?=\w)\|(?<=\w)(?=\W)        | Word boundaries                            |
|            |              |          | (?<=\W)(?=\W)\|(?<=\w)(?=\w)        | Non-word boundaries                        |
| [:cntrl:]  |              |          | [\x00-\x1F\x7F]                     | Control characters                         |
| [:digit:]  |              | \d       | [0-9]                               | Digits                                     |
|            |              | \D       | [^0-9]                              | Non-digits                                 |
| [:graph:]  |              |          | [\x21-\x7E]                         | Visible characters                         |
| [:lower:]  |              |          | [a-z]                               | Lowercase letters                          |
| [:print:]  |              |          | [\x20-\x7E]                         | Visible characters and the space character |
| [:punct:]  |              |          | [][!"#$%&'()*+,./:;<=>?@\^_`{\|}~-] | Punctuation characters                     |
| [:space:]  |              | \s       | [ \t\r\n\v\f]                       | Whitespace characters                      |
|            |              | \S       | [^ \t\r\n\v\f]                      | Non-whitespace characters                  |
| [:upper:]  |              |          | [A-Z]                               | Uppercase letters                          |
| [:xdigit:] |              |          | [A-Fa-f0-9]                         | Hexadecimal digits                         |

**Strange Quirks**
- `grep` does not use the extended list of metacharacters, unless flagged with a `-E`
- `sed` does not use the extended list of metacharacters, unless flagged with a `-E`
- regex pattern extraction normally uses \( \), but can be avoided if using the extended list of characters with the -E flag
- awk and perl automatically use the extended list of regex metacharacters
- `[[:blank:]]` and its alternatives are called character classes
- Character list `[]` require that metacharacters be placed first

<!-- ----------------------------------------------------------------- -->
<!-- Fun links -->
<!-- ----------------------------------------------------------------- -->
## BASH Commands

<!-- ------- -->
<!-- WebView -->
<!-- ------- -->
### If Statements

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

**Syntax**

sed '[address]s/PATTERN/REPLACEMENT/flag`

- address = regular expression specifying which lines to replace, can be a range using `,`
- PATTERN = POSIX compliant regex, not that extended metacharacters are unknown by default
- REPLACEMENT
- flag 
  - `#` = number, specifying which number in the replacement should be replaced, default is 1 (the first)
  - `g` = global
  - `p` = print
  - `w` = write to a file 

**Quirks**

Symbols such as `+`, `?`, `{}`, `()`, do not work unless escaped with `\`. However, using the `-E` flag for the extended metacharacters allow them to be used without escaping 

<!-- ----------------------------------------------------------------- -->
<!-- Fun links -->
<!-- ----------------------------------------------------------------- -->
## Fun links

- Mac terminal cheatsheet - https://github.com/0nn0/terminal-mac-cheatsheet
- Bash cheatsheet: https://gist.github.com/LeCoupa/122b12050f5fb267e75f
- Fake hacking - http://hackertyper.com/ or https://hackertyper.net/
- Simple tutorial - https://www.learnenough.com/command-line-tutorial/basics#sec-cleaning_up
- Emacs game - `emacs -batch -l -dunnet`