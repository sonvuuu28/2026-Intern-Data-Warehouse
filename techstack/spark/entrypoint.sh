#!/bin/bash

SPARK_WORKLOAD=$SPARK_MODE

echo "SPARK_WORKLOAD: $SPARK_WORKLOAD"

if [ "$SPARK_WORKLOAD" == "master" ];
then
  export SPARK_MASTER_HOST=0.0.0.0
  /opt/spark/bin/spark-class org.apache.spark.deploy.master.Master -h 0.0.0.0 --port 7077 --webui-port 8080
elif [ "$SPARK_WORKLOAD" == "worker" ];
then
  /opt/spark/bin/spark-class org.apache.spark.deploy.worker.Worker spark://spark-master:7077 --webui-port 8081
fi