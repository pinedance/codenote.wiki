# 배경

ubuntu 부팅 시 HDD, 네트워크 드라이브, webdav를 자동 연결(mount)할 필요가 있었다. 

# 해결

auto mont의 정보는 `/etc/fstab` file에 설정된다. 이미 부팅시 필요한 HDD 등이 등록되어 있을 것이다. 
아래와 같이 추가 정보를 입력하자. 현재 설정 예시이다. 

## HDD (ntfs)

먼저 HDD를 추가해 보자. 아래와 같이 입력한다. ([ref](http://askubuntu.com/questions/34731/howto-auto-mount-windows-partitions-using-etc-fstab))

```
UUID=D6D02124D0210C75	/media/junho/DATA2	ntfs	defaults	0	0
UUID=449224979224900A	/media/junho/DATA1	ntfs	defaults	0	0
UUID=60009ABF54FFC86A	/media/junho/Backup	ntfs	defaults	0	0

```

`ntfs`는 저장소 형태에 해당한다. 이미 적혀 있는 HDD 입력 양식에 맞추면 된다. 다만 partition 고유의 UUID를 넣어야 하는데, 이를 확인하기 위해서 Gpart package를 사용하였다. 각 요소는 tab으로 구분한다. 

## Samba

다음으로 네트워크 상에 있는 네트워크 드라이브이다. samba를 통해서 연결한다. ([ref](http://www.cyberciti.biz/faq/configure-a-system-to-automount-a-samba-share-with-etcfstab/), [ref](http://forums.debian.net/viewtopic.php?f=5&t=73353 ), [ref](http://ubuntuforums.org/showthread.php?t=1871142))

```
//192.168.31.114/center/	/home/junho/mnt/samba/center/	cifs	username=#####,password=#####,uid=junho,gid=junho	0	0
//192.168.31.114/public3/	/home/junho/mnt/samba/public3/	cifs	username=#####,password=#####,uid=junho,gid=junho	0	0
//192.168.31.127/repository/	/home/junho/mnt/samba/repository/	cifs	username=#####,password=#####,uid=junho,gid=junho	0	0
```

username, password는 네트워크 접근 요소이며, uid, gid는 현 시스템에서 권한을 어떻게 할 것인지 적는다. 주의할 점은 이 명령을 실행시키기 위해서는 시스템에 cifs-utils package가 install되어 있어야 한다는 점이다. 

위의 설정은 부팅 이후에는 다음 명령으로 대신할 수 있다.

```
sudo mount -t cifs //192.168.31.114/center/ ~/mnt/samba/center -o username=###,password=####,uid=junho,gid=junho
```
## Webdav

마지막으로 webdav이다. cubby의 예이다. ([ref](http://askubuntu.com/questions/277873/mount-webdav-fails-on-reboot))

```
https://webdav.cubby.com/	/home/junho/mnt/webdav/cubby	davfs	defaults,_netdev,uid=junho,gid=junho,	0	0
```

_netdev 옵션은 네트워크가 연결되면 연결한다는 의미이다. 이 명령을 시행하는 데에도  davfs2 package가 필요하다. 
문제는 서비스 id와 password를 samba처럼 옵션에 적어 넣을 수 없다는 점이다. 그렇게 하면 error이 뜬다. 이 정보는  davfs2 설정 화일에 넣어 준다. 다음과 같이 해 주면 된다. ([ref](http://www.thetechrepo.com/id%3D537.html))

```
sudo echo “https://webdav.cubby.com/ username password” >> /etc/davfs2/secrets
```

설정을 모두 한 뒤에는 다음 명령으로 적용 여부를 확인해 볼 수 있다. 문제가 있으면 error 메시지로 출력된다. 

```
sudo mount -a
```
