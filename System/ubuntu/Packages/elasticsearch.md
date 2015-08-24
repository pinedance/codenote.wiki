# ref

* [Running as a Service on Linux](https://www.elastic.co/guide/en/elasticsearch/reference/current/setup-service.html)

download and install
```
curl -L -O https://download.elastic.co/elasticsearch/elasticsearch/elasticsearch-1.7.1.deb
sudo dpkg -i elasticsearch-1.7.1.deb
```

test
```
ls /etc/init.d/elasticsearch
sudo service elasticsearch start
curl localhost:9200
```

make it service
```
sudo update-rc.d elasticsearch defaults 95 10
```