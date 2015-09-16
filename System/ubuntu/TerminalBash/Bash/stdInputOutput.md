standard input, standard output, and standard error
==============================================

Redirection reroutes standard input, standard output, and standard error.
-----------------------------------------------------------------

The common redirection commands are:

* `>` : redirects standard output of a command to a file, overwriting previous content.
* `>>` : redirects standard output of a command to a file, appending new content to old content.
* `<` : redirects standard input to a command.
* `|` : redirects standard output of a command to another command.

A number of other commands are powerful when combined with redirection commands:

* `sort` : sorts lines of text alphabetically.
* `uniq` : filters duplicate, adjacent lines of text.
* `grep` : searches for a text pattern and outputs it. ("global regular expression print")

```
# 대소문자 상관 없이 파일 내용에서 'Mount' 찾기 
grep -i Mount mountains.txt
# recursive하게 파일이름과 파일 내용에서 'Mount' 찾기
grep -R Mount ~/
# recursive하게 파일이름에서만 'Mount' 찾기
grep -Rl Mount ~/
```

* `sed` : searches for a text pattern, modifies it, and outputs it.

```
# 파일에서 snow를 rain으로 찾아 바꾸기. (/g가 없으면 처음 1번만 바꾸기)
sed 's/snow/rain/g' forests.txt
```