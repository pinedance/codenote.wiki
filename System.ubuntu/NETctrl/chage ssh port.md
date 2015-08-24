## 포트 변경

```
$ sudo nano /etc/ssh/sshd_config
```

`port 22` 에서 port 숫자 변경. 만약 2020이라면 `port 2020`

## ssh service 재시작

```
$sudo service ssh restart
```

`sudo /etc/init.d/ssh restart` 보다 위의 명령 권장

__주의! 성공하지 못할 경우 다시 접속하지 못할 수가 있다!!!__ 다행히 cloud9 console 접근이 가능해 복구했다.

## 참고

- 일부 사람들은 `/etc/services`의 port도 변경해야 한다고 하였지만 안그래도 되더라
- 서버 작동을 확인하려면 `$ netstat -ntl` 혹은 `sudo netstat -ntlp | grep ssh`
- putty 자체에서 모든 포트를 다 허용하는 것은 아닌듯 ( 22222, 2222 모두 실패했다. )

