#/bin/bash

WORKDIR=/home/dong/zookeeper_exporter_root
IP=`(sed -n "2p" ${WORKDIR}/all_instances/192.168.152.120/auth.txt | cut -d= -f2)`
EXPORTER_PORT=`(sed -n "3p" ${WORKDIR}/all_instances/192.168.152.120/auth.txt | cut -d= -f2)`

nohup $WORKDIR/bin/zookeeper_exporter --zookeeper=${IP}:2181  -bind-addr ":${EXPORTER_PORT}" > $WORKDIR/log/zk-exporter-${IP}.log 2>&1 &

sleep 2

curl -X PUT   -H "Content-Type: application/json"   -d @$WORKDIR/all_instances/192.168.152.120/zookeeper-exporter-service.json   http://127.0.0.1:8500/v1/agent/service/register

