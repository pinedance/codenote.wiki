# node.js

## install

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
