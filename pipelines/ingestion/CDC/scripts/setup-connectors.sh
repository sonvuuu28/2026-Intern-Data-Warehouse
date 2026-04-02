#!/bin/sh

# 1. Chờ Debezium sẵn sàng
echo "Đang chờ Debezium..."
until curl -s http://debezium:8083/connectors > /dev/null; do
  sleep 2
done

# 2. Đăng ký source connectors
for file in /connectors/sources/*.json; do
  [ -f "$file" ] || continue
  echo "Đang cài đặt: $(basename $file)"
  curl -s -X POST -H "Content-Type: application/json" -d @"$file" http://debezium:8083/connectors
done

# 3. Đăng ký sink connectors
for file in /connectors/sinks/*.json; do
  [ -f "$file" ] || continue
  echo "Đang cài đặt: $(basename $file)"
  curl -s -X POST -H "Content-Type: application/json" -d @"$file" http://debezium:8083/connectors
done

echo "Xong sinks!"