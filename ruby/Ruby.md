## Difference between rvm and rbenv
http://www.mindfiresolutions.com/blog/2018/01/rbenv-vs-rvm/

RVM is more suitable for large projecst than rbenv

People in favor of rbenv than rvm: https://dev.to/krtb/why-and-how-i-replaced-rvm-with-rbenv-23ad


<!-- ----------------------------------------------------------- -->
<!-- RVM -->
<!-- ----------------------------------------------------------- -->
## Path warning for RVM
https://stackoverflow.com/questions/18276701/getting-warning-path-is-not-properly-set-up-when-doing-rvm-use-2-0-0-defaul

get warning of not in path

rvm reset will work, tested on 1.29.10
but need to reinstall ruby package to get it back into the path

### Installing RVM on ubuntu
https://github.com/rvm/ubuntu_rvm


### Uninstall rvm
uninstall rvm
https://stackoverflow.com/questions/3558656/how-to-remove-rvm-ruby-version-manager-from-my-system

- sudo rm -rf /etc/profile.d/rvm.sh
- sudo rm -rf /etc/rvm/
- sudo rm -rf /usr/share/rvm/
- rm -rf ~/.rvmrc
- rm -rf ~/.rvm

```bash
rvm implode

rm -rf ~/.rvm

# remove any in bash or profile files

```

<!-- ----------------------------------------------------------- -->
<!-- Rbenv -->
<!-- ----------------------------------------------------------- -->
## Installing Rbenv instead
https://github.com/rbenv/rbenv <br>
Digital ocean has a complete installation guide as a backup, gems, bundler, etc.: https://www.digitalocean.com/community/tutorials/how-to-install-ruby-on-rails-with-rbenv-on-ubuntu-18-04

Install via cloning github repo and pointing the path to its scripts

Cloning repo
```bash
git clone https://github.com/rbenv/rbenv.git ~/.rbenv
```

Adding path to rbenv
```bash
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
```

Initialize
```bash
~/.rbenv/bin/rbenv init
```

Check installation
```bash
curl -fsSL https://github.com/rbenv/rbenv-installer/raw/master/bin/rbenv-doctor | bash
```

Also install `ruby-build` to have easier time to install ruby versions

https://github.com/rbenv/ruby-build/wiki

```bash
git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
```

### Usage
Listing versions
```bash
rbenv install -l
```

Setting a global
```
rbenv global <version>
```

### Gems

> When you install a gem, the installation process generates local documentation. This can add a significant amount of time to each gem’s installation process, so turn off local documentation generation by creating a file called ~/.gemrc which contains a configuration setting to turn off this feature:

```bash
echo "gem: --no-document" > ~/.gemrc
```

<!-- ----------------------------------------------------------- -->
<!-- Github -->
<!-- ----------------------------------------------------------- -->
## Github

### Gollum
```
gem install gollum
gem install github-markdown
```

### Jekyll
