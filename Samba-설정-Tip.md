### edit samba configure

	sudo gedit /etc/samba/smb.conf

### use hangle (cp949)
	
	# in smb.conf
	[global]
	dos charset = cp949
	unix charset = utf-8

### set "home"

	[home]
	path = /home
	writeable = yes
	;browseable = yes
	valid users = breeze, han, junho, ubuntu
	create mask = 0775	# 다른 시스템 생성 화일 mod 0775, 0644
	directory mask = 0775	# 다른 시스템 생성 화일 mod 0775, 0755

### samba restart

	sudo /etc/init.d/smbd restart

※ samba와 linux는 별개이기 때문에 samba로 접근되었다고 해도 linux에 권한이 없으면 읽고 쓸 수 없다. linux에서 자기 소유가 아닌 폴더라면 해당 폴더 권한을 변경해 주어야 한다. 

기타 추자 정보 [마이우분투](http://myubuntu.tistory.com/67)