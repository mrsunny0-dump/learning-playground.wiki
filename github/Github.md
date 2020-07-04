## Pull Requests

## Github pages
Follow these instructions for setting up a DNS with github pages

https://medium.com/@JinnaBalu/godaddy-domain-with-github-pages-62aed906d4ef


### CNAME prefixes for heroku
- https://devcenter.heroku.com/articles/git-clone-heroku-app
- https://stackoverflow.com/questions/1376718/is-it-possible-to-retrieve-your-source-code-from-heroku#:~:text=Just%20go%20to%20https%3A%2F%2F,%2Fdeploy%2Fheroku%2Dgit.&text=If%20you%20haven't%20already,a%20new%20SSH%20public%20key.&text=Use%20Git%20to%20clone%20YOUR_APP_NAME's%20source%20code%20to%20your%20local%20machine.

### Webflow records
Changing from webflow
https://university.webflow.com/article/connecting-a-custom-domain

A records:
13.248.155.104 & 76.223.27.102

A	@	13.248.155.104	1 Hour	Edit
A	@	76.223.27.102	1 Hour

### Records
A records:
185.199.108.153
185.199.109.153, 185.199.110.153, 185.199.111.153

A	@	185.199.108.153	600 seconds	Edit
A	@	185.199.109.153	1 Hour	Edit
A	@	185.199.110.153	1 Hour	Edit
A	@	185.199.111.153	1 Hour

all pointing to @


## Wikis
Creating multi-level sidebars <br>
https://github.com/adriantanasa/github-wiki-sidebar

Rendering wikipages locally <br>
https://github.com/github/gollum

Having table of contents per wikipage, need to be in subfolder <br>
https://stackoverflow.com/questions/9239588/toc-or-sidebar-in-github-wiki

Some notes for sidebars
> Clone your GitHub wiki. (There’s a Git section in the wiki. You can checkout your wiki-like code.)
Create _Sidebar.md
> In normal wiki pages, use [[link]] for the sidebar
Commit and push back to GitHub
This process is a pain in the ass. I’m surprised this “gollum” wiki has any acceptance.
> Also: **_Sidebar.md is therefore global for all pages. I would have to organize my wiki into folders, so I can define different sidebars for different pages.**

Fork pull strategy

https://reflectoring.io/github-fork-and-pull/

### Removing default beep

https://perltech.blogspot.com/2017/11/disabling-terminal-bell-in-windows.html

1. Open Control Panel.
2. Select Hardware and Sound.
3. Select Sound.
4. Move to Sounds Tab.
5. Move to "Default Beep" within the Program Events box.
6. Highlight it by clicking, and select the Sounds dropdown.
7. Select (none).
8. Press OK.