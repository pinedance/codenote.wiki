# Directory / File

```
ls -als          # LiSt
find <location> -name 'sometext'     # sometext가 이름에 들어가는 file을 location에서 찾아줌
```

```
cd <directory>     # Change Directory 
pwd   # Present Working Directory
```

```
mkdir   # Make a directory
rm <file>     # ReMove / 디렉토리를 지울 때는 -r 옵션(recursive)
```

```
mv <file1> <file2>   # Move
cp <file1> <file2>   # CoPy
mv -r <directory1> <directory2>   # 디렉토리의 경우 -r 옵션(recursive)
cp -r <directory1> <directory2>   # 디렉토리의 경우 -r 옵션(recursive)
```

```
cat <file>     # file 내용 보기
head -n <file>           # 앞에서 n줄 까지 보기
tail -n <file>           # 뒤에서 n줄 까지 보기
more <file>       # file의 내용을 한 화면씩 보기 
grep 'sometext' <filename>    # file에 있는 해당 문자열을 찾아줌
```

`ls -al | more` : ls 명령의 출력을 more로 보내어서 리스팅을 한 페이지씩 보이게 한다.


바로가기 만들기
```
ln -s <file> <shortcut>   # LiNk, -s 옵션이 없으면 hardlink
```

파일이나 디렉토리에 대한 읽기(r), 쓰기(w), 실행하기(x) 소유권을 변경
```
chmod
```

소유자 변경
```
chown
```


