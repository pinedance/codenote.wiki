error massage

```
E: dpkg was interrupted, you must manually run 'sudo dpkg --configure -a' to correct the problem.
```

[here](http://askubuntu.com/questions/483611/e-dpkg-was-interrupted-you-must-manually-run-sudo-dpkg-configure-a-to-cor)
[here](http://ubuntuforums.org/showthread.php?t=1793058)

```
cd /var/lib/dpkg/updates
sudo rm *
sudo apt-get update
```

or 

```
sudo rm /var/lib/dpkg/available

```