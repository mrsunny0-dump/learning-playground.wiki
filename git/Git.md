https://www.mokacoding.com/blog/symliks-in-git/

The reference path of the source file should be relative to the repository, not absolute to the machine.

```bash
# Not good for Git repositories
ln -s /Users/gio/repo/foo.md ./bar/foo.md

# Good for Git repositories
cd ./bar && ln -s ../foo.md foo.md
```

Ignore casing
```bash
git config core.ignorecase false
```

Remapping existing repo to use sparsecheckout
Good blog post on this: https://github.blog/2020-01-17-bring-your-monorepo-down-to-size-with-sparse-checkout/
```bash
git sparse-checkout init --cone
git set /path/to/file
```

Removing all staged files (this may be helpful for beginning to use sparse-checkout): https://stackoverflow.com/questions/23517464/error-cannot-pull-with-rebase-you-have-unstaged-changes
```bash
git checkout --
```

### Case sensitivitiy
https://www.hanselman.com/blog/GitIsCasesensitiveAndYourFilesystemMayNotBeWeirdFolderMergingOnWindows.aspx

```bash
git config --global core.ignorecase true

# two step process to change case sensitivity
git mv foo foo2
git mv foo2 FOO
git commit -m "changed case of dir"
```

### Learning
https://learngitbranching.js.org/


## SparseCheckout

https://github.blog/2020-01-17-bring-your-monorepo-down-to-size-with-sparse-checkout/

disabling
```bash
git sparse-checkout disable 
```


(2014 - https://theoryl1.wordpress.com/2014/08/28/remove-sub-directory-from-git-sparse-checkout/)
1. first delete the sub directory
2. open .git/info/sparse-checkout , delete the sub directory name in the list
3. git read-tree -mu HEAD

### Git Diagram

http://marklodato.github.io/visual-git-guide/index-en.html

### Revert/Reset/Checkout

**Revert**
Creates a commit and tries to undo the changes

**Reset**
Goes back to a previous state, or unstages the current files

**Checkout**

## Stash
git stash list

git stash show

git stash drop id

git stash clear