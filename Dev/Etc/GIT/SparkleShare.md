# follow me

```
$ sudo add-apt-repository ppa:git-core/ppa

$ sudo add-apt-repository ppa:eugenesan/ppa

$ sudo apt-get update

$ sudo apt-get install sparkleshare
```
From [here](http://linuxg.net/how-to-install-sparkleshare-1-2-0-on-ubuntu-13-10-13-04-12-10-12-04-linux-mint-16-15-14-13-pear-os-8-7-and-elementary-os-0-2/)


```
$ sudo add-apt-repository ppa:git-core/ppa

$ sudo add-apt-repository ppa:rebuntu16/sparkleshare+unofficial

$ sudo apt-get update

$ sudo apt-get install sparkleshare
```
From [here](http://linuxg.net/how-to-install-sparkleshare-1-2-0-on-ubuntu-13-04-12-10-12-04-and-linux-mint-15-14-13/)

# 1. Dowonload Sparkleshare

[download page](http://sparkleshare.org/)

## how to intstall

### Step1 

add 3rd-party repository

follow [here](https://launchpad.net/~rebuntu16/+archive/sparkleshare+unofficial)

```
sudo add-apt-repository ppa:rebuntu16/sparkleshare+unofficial
```

### Step2

follow [README](https://github.com/hbons/SparkleShare/tree/master/SparkleShare)

## 2. Customizing

### set default folder([ref](https://github.com/hbons/SparkleShare/issues/1028))

1. Install SparkleShare, but don`t add any connections. Close SparkleShare.
2. Open file: `c:\Users\%username%\AppData\Roaming\sparkleshare\config.xml`
3. Add string `<folders_path>d:\SparkleShare</folders_path>` before `<notifications>True</notifications>` string. It redirect your sparkleshare folder to a new place.

## 3. Take it easy

my own cloud!!! : [sparkleshare with gitlab](http://www.ioexception.de/2013/08/03/self-hosted-dropbox-killer-with-sparkleshare-and-gitlab/)