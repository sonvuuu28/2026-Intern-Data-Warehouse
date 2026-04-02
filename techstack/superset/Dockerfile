FROM apache/superset:latest

# Chuyển qua quyền root để cài đặt thêm thư viện và dependencies
USER root

# Cách an toàn nhất cho mọi version Superset: dùng pip có sẵn cài thẳng package vào 
# thư mục gốc /app/pythonpath (được Superset thiết kế để chứa plugin & ưu tiên load)
RUN pip install --no-cache-dir -t /app/pythonpath \
    psycopg2-binary \
    clickhouse-connect

# Chuyển lại về user superset để chạy ứng dụng (best practice)
USER superset
