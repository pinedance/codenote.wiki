# github wiki 주소
git clone https://github.com/pinedance/learnLinux.wiki.git
# gitbucket wiki 주소
git clone git@bitbucket.org:pinedance/learnlinux.git/wiki

# 전자의 폴더 내용을 후자로 이동

git add -A
git commit -m "migrate"
git push -u origin --all