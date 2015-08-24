설치한 Rstudio server에서 그려진 plot에 non-ascii 글자들(한글, 한자)가 제대로 표시되지 않았다. 

브라우저 기본 폰트가 있기 때문에 일반 글자들은 display 되었지만, plot은 server 내에서 그려져 그림으로 나타나기 때문에

server에 폰트가 없을 경우 plot의 label이 표시되지 않았던 것이다. 

결과적으로 EC2 ubuntu에 한글(한자)을 표시할 font가 충분하지 않았던 것이 원인이었다. 

외부 폰트를 이식하여 이 문제를 해결할 수 있었다. 

-------------------

1) 외부 폰트를 `/usr/share/fonts`에 복사한다. 

2) 다음 명령을 통해 시스템에 폰트를 인식시킨다. 
```
fc-cache -f -v
```

3) 잘 동작하지 않는다면 다시 login 한다.

from [here](http://codeheart.tistory.com/73)
from [here](http://extjs.makewebapp.net/archives/174)