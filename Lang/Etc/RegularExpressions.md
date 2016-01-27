비참조그룹
----------

ref : 처음 시작하는 정규식표현. 한빛미디어. 84

선후관계를 설명하기 위해 `(..)`를 써야 할 때가 있다. 하지만 괄호를 설정하면 `참고그룹`이 설정되어 메모리에 저장되게 되고 `$1`, `$2` 등으로 지시될 수 있다.

다시 사용하지 않을 부분에 대해서는 `비참조그룹`으로 설정하면 속도가 향상되고 `$1` 등 숫자를 고려하지 않아도 된다. 

* 참조그룹예시 : `(the|The|THE)`
* 비참조그룹예시 : `(?:the|The|THE)` 대소문자 무시 옵션을 쓰면 다음과 같이 나타낼 수 있다. `(?i)(?:the)`, `(?:(?i)the)`, `(?i:the)`

탐색
-----

ref : 처음 시작하는 정규식표현. 한빛미디어. 123-130

### 전방(좌측)탐색 | Lookaheads

긍정형

* `/ancyent (?=marinere)/` => 오른쪽에 marinere가 있는 ancyent를 찾음. (marinere는 검색결과에 포함되지 않음)
* `/(?i)ancyent (?=marinere)/` => 대소문자에 상관 없이 찾아줌

부정형

* `/ancyent (?!marinere)/` => 오른쪽에 marinere가 없는 ancyent를 찾음. (marinere는 검색결과에 포함되지 않음)

### 후방(우측)탐색 | Lookbehinds

긍정형

* `/(?<=ancyent) mariene/` => 왼쪽에 ancyent가 있는 mariene를 찾음. (ancyent는 검색결과에 포함되지 않음)

부정형

* `/(?<!ancyent) mariene/` => 왼쪽에 ancyent가 없는 mariene를 찾음. (ancyent는 검색결과에 포함되지 않음)

