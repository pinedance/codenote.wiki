GIT
===

### [git에서 원격저장소의 branch 가져오기](http://blog.outsider.ne.kr/641)

remote repo branch name 확인 : `git branch -r`

remote, local branc name 모두 확인 : `git branch -a`

```
git checkout -b localevent origin/eventsource
```

remote와 local의 branch name이 같은 경우는 `git checkout -t origin/eventsource` 이렇게

### [branch commit을 하나로 합쳐 merge하기](http://backlogtool.com/git-guide/kr/stepup/stepup7_7.html)

```
# Switched to branch 'master'
git checkout master
# do it!
git merge --squash issue1
```

### [Cancle merge, commit](http://anster.tistory.com/162)

```
git reset --hard ORIG_HEAD
```

If you wanna keep your changes `git reset --merge ORIG_HEAD`

Issues
-------

### [윈도우에서 git로 작업할때 줄바꿈 문제 해결](http://totoro3040.blogspot.kr/2013/12/git.html)

Git은 커밋할 때 자동으로 CRLF를 LF로 변환해주고 반대로 Checkout할 때 LF를 CRLF로 변환해 주는 기능이 있다. core.autocrlf 설정으로 이 기능을 켤 수 있다. 윈도에서 이 값을 true로 설정하면 Checkout할 때 LF 문자가 CRLR 문자로 변환된다

확인방법은 .gitconfig 파일을 열어보면 된다.

```
git config --global core.autocrlf true
```

