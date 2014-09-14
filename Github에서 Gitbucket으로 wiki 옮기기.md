github wiki 주소 clone
```
git clone https://github.com/pinedance/learnLinux.wiki.git
```
gitbucket wiki 주소 clone
```
git clone git@bitbucket.org:pinedance/learnlinux.git/wiki
```

전자의 폴더 내용을 후자로 이동

후자 폴더에서 push
```
git add -A
git commit -m "migrate"
git push -u origin --all
```