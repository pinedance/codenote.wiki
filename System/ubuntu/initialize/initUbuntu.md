initiate Ubuntu Server
====================

git
---

install git

```
apt-get install git
```

generate ssh key

* [Generating SSH keys](https://help.github.com/articles/generating-ssh-keys/)

```
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"
```

nodejs
------

install nodejs using NVM

ref

* [nvm github](https://github.com/creationix/nvm)
* [How To Install Node.js with NVM (Node Version Manager) on a VPS](https://www.digitalocean.com/community/tutorials/how-to-install-node-js-with-nvm-node-version-manager-on-a-vps)

```
curl -o- https://raw.githubusercontent.com/creationix/nvm/v0.26.1/install.sh | bash
source ~/.profile
nvm install stable
n=$(which node);n=${n%/bin/node}; chmod -R 755 $n/bin/*; sudo cp -r $n/{bin,lib,share} /usr/local
```

cloud9
-------

ref

* [github/c9/core](https://github.com/c9/core)

```
git clone git://github.com/c9/core.git c9sdk
cd c9sdk
scripts/install-sdk.sh
```

ruby
----

install ruby using RVM

ref

* [rvm](https://www.rvm.io/)

```
gpg --keyserver hkp://keys.gnupg.net --recv-keys 409B6B1796C275462A1703113804BB82D39DC0E3
\curl -sSL https://get.rvm.io | bash -s stable --ruby
source /home/ubuntu/.rvm/scripts/rvm
```

R
--

### R-core-dev

```
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys E084DAB9
echo "deb http://cran.rstudio.com/bin/linux/ubuntu trusty/" | sudo tee -a /etc/apt/sources.list
sudo apt-get install r-base-dev
```

### Rstudio Server

```
sudo apt-get install gdebi-core -y
wget https://download2.rstudio.org/rstudio-server-0.99.473-amd64.deb
sudo gdebi rstudio-server-0.99.473-amd64.deb
```

### Shiny Server

```
sudo su - \
-c "R -e \"install.packages('shiny', repos='https://cran.rstudio.com/')\""
wget https://download3.rstudio.org/ubuntu-12.04/x86_64/shiny-server-1.4.0.721-amd64.deb
sudo gdebi shiny-server-1.4.0.721-amd64.deb
```

change conf `/etc/shiny-server/shiny-server.conf` after install

* [How to Set up a Shiny Server](http://anthony.boyles.cc/how-to-setup-a-shiny-server/)

```
# inside /etc/shiny-server/shiny-server.conf
listen 8989;
run_as ubuntu;
site_dir /home/ubuntu/Labs/R/shinyApp;
```

```
sudo chown -R ubuntu /srv/shiny-server/
sudo chgrp -R ubuntu /srv/shiny-server/
```






