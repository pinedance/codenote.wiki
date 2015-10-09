
mogno shell
------------

[mongo Shell Quick Reference](http://docs.mongodb.org/manual/reference/mongo-shell/#mongo-shell-quick-reference)

[mongo Shell Methods](http://docs.mongodb.org/v3.0/reference/method/#mongo-shell-methods)


authentication
----------------

설정


`/etc/mongod.conf` 설정 화일에서 `auth` 부분을 uncomment


등록

```
use admin
db.createUser(
  {
    user: "junho",
    pwd: "780419",
    roles: [ { role: "userAdminAnyDatabase", db: "admin" } ]
  }
)
```

사용

```
use admin
db.auth(<username>, <password>)
```

원격접속
----------------

`/etc/mongod.conf` 설정 화일에서 `bind_ip`를 uncomment하고 특정 ip를 넣음. ex) `bind_ip = 192.168.73.18`

임의의 접근을 허용하려면 `bind_ip = 0.0.0.0` [ref](http://aeonmedia.eu/2011/04/mongodb-setup-config-to-connect-by-remote-hosts-debian/)

단, authentication 설정을 한 상태에서 실시한다. 

[json file dump](http://zaiste.net/2012/08/importing_json_into_mongodb/)
----------------

```
// seed.json
[
    { name: "Widget 1", desc: "This is Widget 1" },
    { name: "Widget 2", desc: "This is Widget 2" }
]
```

위와 같은 형태일 때
```
mongoimport --db <db-name> --collection <coll-name> --type json --file <seed.json> --jsonArray
```

```
{ name: "Widget 1", desc: "This is Widget 1" }
{ name: "Widget 2", desc: "This is Widget 2" }
```

위와 같은 형태일 때
```
mongoimport --db <db-name> --collection <coll-name> --type json --file <seed.json>
```
