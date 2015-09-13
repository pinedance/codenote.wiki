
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
    user: "ongoing",
    pwd: "ansgjsdusrn",
    roles: [ { role: "userAdminAnyDatabase", db: "admin" } ]
  }
)
```

사용

```
use admin
db.auth(<username>, <password>)
```