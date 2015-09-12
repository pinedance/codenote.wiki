GIT
===

### [git에서 원격저장소의 branch 가져오기](http://blog.outsider.ne.kr/641)

remote repo branch name 확인 : `git branch -r`

remote, local branc name 모두 확인 : `git branch -a`

```
git checkout -b localevent origin/eventsource
```

remote와 local의 branch name이 같은 경우는 `git checkout -t origin/eventsource` 이렇게
