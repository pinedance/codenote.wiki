Sparkleshare + Bitbucket + LinuxMint13 에서 만나타나는 현상(윈도우7에서는 나타나지 않음)

아래와 같은 error massage가 나타남. 
```
fatal: protocol error: expected old/new/ref, got 'shallow e7d25bf6b7ef69ba369712bc8bd722227670f4a4'
```

다음과 같이 해결하였음([ref](https://bitbucket.org/site/master/issue/9292/git-19-client-errors-to-do-with-shallow))

해당 폴더에 다음과 같이 입력

```
git fetch --unshallow
```
