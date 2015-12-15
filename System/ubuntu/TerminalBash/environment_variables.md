Environment Variables
=====================

ref : [EnvironmentVariables@ubnuntu](https://help.ubuntu.com/community/EnvironmentVariables)

Manipulating environment variables and values
-------------------------------------------

### Setting values to environment variables

이미 값이 있는 경우

```
LANG=he_IL.UTF-8
```

값을 처음 지정하는 경우

```
export EDITOR=nano
```

### Examining values of environment variables


전체를 볼 때

```
env
```

특정한 값만 볼 때 

```
echo $TERM
# or  env | grep TERM
```

### Erasing environment variables

```
export LC_ALL=				# 값만 지울 때
unset LC_ALL					# 변수까지 지울 때
```

### Example 

java home 설정

```
export JAVA_HOME=/usr/lib/jvm/java-7-openjdk-amd64/	# 설정
env | grep JAVA_HOME				# 확인
 ```

 ***

 Persistent environment variables
-----------------------------

### Session-wide environment variables

When running as a login shell, Bash will read `~/.bash_profile` (or, if that doesn't exist, `~/.profile`) on startup. In some cases, this file reads `~/.bashrc` as well.

When running as a non-login shell, Bash will read `~/.bashrc`.

shell이 시작될 때마다 자동실행되는 파일

* login-shell인 경우( `/bin/bash -l` ) `~/.profile`의 내용 실행

* non-login shell인 경우( `/bin/bash` ) `~/.bashrc`의 내용 실행

### System-wide environment variables

`/etc/environment`의 내용이 적용된다. 

This file is specifically meant for system-wide environment variable settings. It is not a script file, but rather consists of assignment expressions, one per line.





