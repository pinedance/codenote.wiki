error massage

```
E: dpkg was interrupted, you must manually run 'sudo dpkg --configure -a' to correct the problem.
```

다음 방법으로 해결 하였음
[here](http://askubuntu.com/questions/483611/e-dpkg-was-interrupted-you-must-manually-run-sudo-dpkg-configure-a-to-cor)

```
cd /var/lib/dpkg/updates
sudo rm *
sudo apt-get update
```

[here](http://ubuntuforums.org/showthread.php?t=1793058)
or 

```
sudo rm /var/lib/dpkg/available

```