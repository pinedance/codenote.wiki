## dpkg: dependency problems prevent configuration of grub-pc

machine app upgrade 도중 dpkg와 관련된 error 발생. 이후 apt-get install 실행 되지 않음

아래와 같이 처리

[ref](http://ubuntuforums.org/showthread.php?t=2187618)

```
# 기존 dpkg 삭제
sudo dpkg --purge grub-pc grub-gfxpayload-lists
sudo apt-get remove --purge grub-pc grub-gfxpayload-lists
sudo apt-get clean
sudo apt-get autoremove

# 다시 dpkg 설치
sudo apt-get update
sudo apt-get install grub
sudo apt-get install grub-pc
sudo apt-get install grub-gfxpayload-lists
sudo grub-install /dev/sda

# 오류 처리
sudo apt-get -f install
```