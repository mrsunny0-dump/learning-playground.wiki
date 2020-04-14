https://www.mokacoding.com/blog/symliks-in-git/

The reference path of the source file should be relative to the repository, not absolute to the machine.

```bash
# Not good for Git repositories
ln -s /Users/gio/repo/foo.md ./bar/foo.md

# Good for Git repositories
cd ./bar && ln -s ../foo.md foo.md
```