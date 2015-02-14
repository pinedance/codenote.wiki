[Input Method (입력기, 한글)](http://kwonnam.pe.kr/wiki/linux/inputmethod)

PPA가 아닌 ubuntu repository에서 가져오면 구번전으로 잘 작동하지 않는다. 

```
sudo add-apt-repository ppa:createsc/3beol
sudo apt-get update; sudo apt-get install ibus ibus-hangul
```

시스템 language support에서 기본 입력기를 ibus로 설정함

