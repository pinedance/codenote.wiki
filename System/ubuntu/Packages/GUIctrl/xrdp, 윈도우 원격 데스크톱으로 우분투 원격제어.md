### 1. xrdp 설치

	$ sudo apt-get install xrdp

### 2. 설치 후 방화벽 해제

	$ sudo ufw allow 20

	$ sudo ufw allow 21

### 3. 문제 해결

#### * 로그인 성공 후 아이콘이 보이지 않는 경우

  1. 재접속
  2. ssh 설치

	`$ sudo apt-get install ssh`

#### * 작업 표시줄이 보이지 않는 경우

  1. gnome-panel 설치
	
	`$ sudo apt-get install gnome-panel`

	`$ echo "gnome-session --session=gnome-fallback" > ~/.xsession`

  ※ `$ echo "gnome-session --session=gnome-2D" > ~/.xsession`라고 되어 있는 곳도 있다.
	
#### * xrdp restart

	`$ sudo /etc/init.d/xrdp restart`

[source](http://harryp.tistory.com/14)