#!/bin/sh

# 1. Chờ Debezium sẵn sàng
echo "Đang chờ Debezium..."
until curl -s http://debezium:8083/connectors > /dev/null; do
  sleep 2
done

# 2. Đăng ký các connectors từ file JSON
for file in /connectors/*.json; do
  [ -f "$file" ] || continue
  echo "Đang cài đặt: $(basename $file)"
  curl -s -X POST -H "Content-Type: application/json" -d @"$file" http://debezium:8083/connectors
  echo "" 
done

echo "Xong!"
