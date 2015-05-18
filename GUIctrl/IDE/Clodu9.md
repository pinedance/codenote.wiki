# cloud9 Server

## setup cloud9 on my own server

1. install node.js [ref](https://github.com/joyent/node/wiki/Installing-Node.js-via-package-manager#debian-and-ubuntu-based-linux-distributions)

2. Clone Cloud9's Git repository to your server and install [ref](https://github.com/c9/core/)

## install

node server.js

then, visit http://localhost:8181/ide.html to load Cloud9.

```
node server.js -p 8181 -l 0.0.0.0 -a :
```