# 배경

ubuntu 부팅 시 HDD, 네트워크 드라이브, webdav를 자동 연결(mount)할 필요가 있었다. 

# 해결

auto mont의 정보는 `/etc/fstab` file에 설정된다. 이미 부팅시 필요한 HDD 등이 등록되어 있을 것이다. 
아래와 같이 추가 정보를 입력하자. 현재 설정 예시이다. 

## HDD (ntfs)

먼저 HDD를 추가해 보자. 아래와 같이 입력한다. ([ref](http://askubuntu.com/questions/34731/howto-auto-mount-windows-partitions-using-etc-fstab))

```
# FileSystem Device Name    Mount Point FileSystem Type Mount Option    Dump
UUID=D6D02124D0210C75	/media/junho/DATA2	ext4	defaults	0	2
UUID=449224979224900A	/media/junho/DATA1	ext4	defaults	0	2
UUID=60009ABF54FFC86A	/media/junho/Backup	ext4	defaults	0	2
```

이미 적혀 있는 HDD 입력 양식에 맞추면 된다. 다만 partition 고유의 UUID를 넣어야 하는데, 이를 확인하기 위해서 Gpart package를 사용하였다. 각 요소는 tab으로 구분한다. 

### [설명](http://movenpick.tistory.com/34)

1.FileSystem Device Name(파일시스템장치명)

    파일시스템장치명은 곧 파티션들의 위치를 말합니다. 위에 fdisk -l를 처서 나온 부분을 보시면 /dev/sdb1~6까지의 파티션장치의 위치 즉, 주소를 나타내는것이 보일겁니다.
    이러한 장치면을 써주는 필드입니다. 그대로 /dev/sdb1이런식으로 쓸수도있지만
    라벨(Label)을 이용해서도 사용 가능합니다. 다른 항목들 소개후 라벨과 장치명 모두 사용하는 예를 들어보도록 할께요.

2.Mount Point(마운트포인트)

    등록할 파티션을 어디에 위치한 디렉토리에 연결할것인지 설정하는 필드입니다.
    마운트 시켜줄 디렉토리 경로를 써주시면되요.

3.FileSystem Type(파일시스템 종류)

    ext : 초기 리눅스에서 사용하였던 종류, 현재는 사용하지 않습니다.
    ext2 : 현재도 사용하며, 긴~파일시스템이름을 지원하는것이 특징입니다.
    ext3 : 저널링 파일시스템, ext2보다 파일시스템의 복수/보안기능을 크게향상되었고 현재 기본 파일시스템으로 쓰이고 있습니다.
    ext4 : 16TB까지만 지원하던 ext3과 달리 더큰 용량을 지원하며, 삭제된 파일 복구, 파일 시스템 점검속도가 훨~씬 빨라진 파일시스템입니다.
    iso9660 : DVD/CD-ROM을 위한 표준 파일시스템으로 읽기만 가능합니다.
    nfs : 원격서버에서 파일시스템 마운트할때 사용하는 시스템(Network File System)
    swap : 스왑파일시스템, 스왑공간으로 사용되는 파일시스템에 사용합니다.
    ufs : Unix system에서 표준 파일시스템으로 사용합니다.(Unix File System)
    vfat : 윈도우95/98등등 ntfs를 지원하기위한 파일시스템에 사용합니다.
    msdos : MS-DOS파티션을 사용하기위한 파일시스템에 사용합니다.
    ntfs : 윈도우NT/2000의 nfts를 지원하기위한 파일시스템에 사용합니다.
    hfs : MAC컴퓨터의 hfs를 지원하기위한 파일시스템에 사용합니다.
    hpfs : hpfs를 지원하기위한 파일시스템에 사용합니다.
    sysv : Unix system v를 지원하기위한 파일시스템에 사용합니다.
    ramdisk : RAM을 지원하기위한 파일시스템에 사용합니다.

4.Mount Option(마운트옵션)

    파일시스템에 맞게 사용되는 옵션들을 설정하는 필드입니다.
    default : rw, nouser, auto, exec, suid속성을 모두 설정
    auto : 부팅시 자동마운트
    noauto : 부팅시 자동마운트를 하지않음
    exec : 실행파일이 실행되는것을 허용
    noexec : 실행파일이 실행되는것을 불허용
    suid : SetUID, SetGID 사용을 허용
    nosuid : SetUID, SetGID 사용을 불허용
    ro :  읽기전용의 파일시스템으로 설정
    rw : 읽시/쓰기전용의 파일시스템으로 설정
    user : 일반사용자 마운트 가능
    nouser : 일반사용자 마운트불가능, root만 가능
    quota : Quota설정이 가능
    noquota : Quota설정이 불가능

5.Dump

    덤프(백업)가 되어야 하는지 설정하는 필드입니다.
    덤프 옵션은 0과 1만 존재합니다.
    0 : 덤프가 불가능하게 설정
    1 : 덤프가 가능하게 설정

6.File Sequence Check Option

    fsck에 의한 무결성 검사 우선순위를 정하는 옵션입니다.
    0,1,2 총 3가지 옵션이 존재합니다.
    0 :  무결성 검사를 하지 않습니다.
    1 : 우선순위 1위를 뜻하며, 대부분 루트부분에 설정을 해놓습니다.
    2 : 우선순위 2위를 뜻하며, 1위를 검사한후 2위를 검사합니다.
    대부북 루트부분이 1이기때문에 루트부분 검사후 검사합니다.

`df`를 이용해 마운트가 정상적으로 이루어졌는지 확인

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
