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

