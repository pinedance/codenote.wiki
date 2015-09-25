NPM
====

sudo 쓰지 말자. 
----------------

gem도 그렇듯, sudo를 쓰면 권한 문제 때문에 문제를 일으킬 수 있다. 아래처럼 해당 폴더 권한을 바꾸자. 

```
sudo chown -R $(whoami) ~/.npm
sudo chown -R $USER /usr/local/lib/node_modules
sudo chown -R $USER /usr/local
sudo chown -R $USER /tmp
```

[ref](http://stackoverflow.com/questions/16151018/npm-throws-error-without-sudo)

npm update
------------

스스로를 이용해 update 할 수 있다. 

```
npm install -g npm
```

update node using npm
---------------------

```
sudo npm cache clean -f
sudo npm install -g n
sudo n stable
```

[ref](http://davidwalsh.name/upgrade-nodejs)
