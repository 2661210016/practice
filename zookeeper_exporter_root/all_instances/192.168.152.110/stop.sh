#/bin/bash

WORKDIR=/home/dong/zookeeper_exporter_root
IP=`(sed -n "2p" ${WORKDIR}/all_instances/192.168.152.110/auth.txt | cut -d= -f2)`
EXPORTER_PORT=`(sed -n "3p" ${WORKDIR}/all_instances/192.168.152.110/auth.txt | cut -d= -f2)`

echo "正在停止 zookeeper-exporter 进程..."
pkill -9 -f "zookeeper_exporter --zookeeper=${IP}:2181 -bind-addr :${EXPORTER_PORT}"
sleep 1


echo "正在从 Consul 注销 zookeeper-exporter 服务..."
curl -X PUT http://127.0.0.1:8500/v1/agent/service/deregister/zookeeper_exporter-${EXPORTER_PORT}

echo "zookeeper-exporter 停止 + Consul 注销完成！"
