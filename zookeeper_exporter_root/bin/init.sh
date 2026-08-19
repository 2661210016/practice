# 封装的函数：批量生成zookeeper-exporter实例
deploy_all() {
    WORKDIR=/home/dong/zookeeper_exporter_root
   local NUM=`cat ./all_auth.txt | wc -l`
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
    done
}

# 调用函数执行（保留原脚本的执行效果）
#deploy_all
