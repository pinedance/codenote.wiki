node.js
========

install
--------

### ubuntu

[nvm](https://www.npmjs.com/package/nvm)을 이용하자

Change NODE_PATH after that like [this](https://github.com/creationix/nvm/issues/586)

```
# NODE_PATH 수정
echo "export NODE_PATH=$NODE_PATH:`npm root -g`" >> ~/.bashrc && source ~/.bashrc
```

### OSX

ref [1](http://stackoverflow.com/questions/16904658/node-version-manager-install-nvm-command-not-found)

```
brew update && brew upgrade
brew install nvm
source ~/.nvm/nvm.sh
```

Tutorials
----------

* [[Node.js] 배우는 방법](http://mobicon.tistory.com/224)

### Post

[The Node Beginner Book](http://www.nodebeginner.org/index-kr.html)

[Felix's node.js Beginners Guide](http://pismute.github.io/nodeguide.com/beginner.html)

[src@여름으로 가는 문](http://blog.doortts.com/253)

eBook
-----

* [mastering nodejs](http://visionmedia.github.io/masteringnode/)

set ENVironment
----------------

[Bootstraping a Node.js App for Dev/Prod Environment](http://himanshu.gilani.info/blog/2012/09/26/bootstraping-a-node-dot-js-app-for-dev-slash-prod-environment/)