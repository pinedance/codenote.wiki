error massage

```
E: dpkg was interrupted, you must manually run 'sudo dpkg --configure -a' to correct the problem.
```

아무래도 dpkg를 손대는 것은 아닌 것 같음.

다음 방법으로 해결 하였음
[here](http://askubuntu.com/questions/483611/e-dpkg-was-interrupted-you-must-manually-run-sudo-dpkg-configure-a-to-cor)

```
cd /var/lib/dpkg/updates
sudo rm *
sudo apt-get update
```

아래 방법은 시도해 보지 못했음
[here](http://ubuntuforums.org/showthread.php?t=1793058)

```
sudo rm /var/lib/dpkg/available

```