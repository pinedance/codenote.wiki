[ref](http://www.indjango.com/ubuntu-open-as-administrator-in-right-click-menu/)

# Ubuntu 14.04

```
sudo add-apt-repository ppa:noobslab/apps
sudo apt-get update
sudo apt-get install open-as-administrator
```

and restart nautilus

```
killall nautilus && nautilus &
```