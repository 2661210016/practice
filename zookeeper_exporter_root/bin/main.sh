#!/bin/bash

. start_all.sh
. stop_all.sh

WORKDIR=/home/dong/zookeeper_exporter_root
EXPORTER_PORT=$2
NUM=`cat ./all_auth.txt | wc -l`
deploy_all() {
    for i in $(seq 1 $NUM);do
        local IP=`sed -n "${i}p" ./all_auth.txt | awk '{print $1}'`
        local MODULE_EN=`sed -n "${i}p" ./all_auth.txt | awk '{print $2}'`
        local MODULE_CN=`sed -n "${i}p" ./all_auth.txt | awk '{print $3}'`
        local CI_NAME=`sed -n "${i}p" ./all_auth.txt | awk '{print $4}'`
        local ZK_HOST=`sed -n "${i}p" ./all_auth.txt | awk '{print $1}'`


        ls "../all_instances/$IP" >/dev/null 2>&1 || cp -ra ../model ../all_instances/$IP

        sed -i "s/IP/$IP/" ../all_instances/$IP/auth.txt
        sed -i "s/EXPORTER_PORT/$EXPORTER_PORT/" ../all_instances/$IP/auth.txt

        sed -i "s/EXPORTER_PORT/$EXPORTER_PORT/" ../all_instances/$IP/zookeeper-exporter-service.json
	sed -i "s/MODULE_EN/$MODULE_EN/" ../all_instances/$IP/zookeeper-exporter-service.json
        sed -i "s/MODULE_CN/$MODULE_CN/" ../all_instances/$IP/zookeeper-exporter-service.json
        sed -i "s/CI_NAME/$CI_NAME/" ../all_instances/$IP/zookeeper-exporter-service.json
        sed -i "s/ZK_HOST/$ZK_HOST/" ../all_instances/$IP/zookeeper-exporter-service.json

        sed -i "s#model#all_instances/$IP#g" ../all_instances/$IP/start.sh
        sed -i "s#model#all_instances/$IP#g" ../all_instances/$IP/stop.sh
	EXPORTER_PORT=$((EXPORTER_PORT+1))
    done
}

if [ "$1" == "start" ];then
	if [ "$2" -gt 0 ] && [ "$2" -lt 30000 ];then
		deploy_all
		start_all
		echo "over"
	else
		echo "第二个参数不对，请输入端口号"
		exit 1
	fi
elif [ "$1" == "stop" ];then
	stop_all
	echo "over"
else
	echo "第一个参数不对，请输入start或者stop"
fi



