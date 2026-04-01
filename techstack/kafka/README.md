# CONFIG
## Broker
### 1. Core
- `KAFKA_LISTENER_SECURITY_PROTOCOL_MAP`: Mã hóa data khi qua các cổng. 
    - Value **PLAINTEXT** là ko mã hóa.
    - **INTERNAL** (BROKER, CONTROLLER): Có thể để PLAINTEXT nếu tin tưởng WAN.
    - Cổng PLAINTEXT mặc định để phục vụ các lib cũ.
    - Nếu dùng phương thức mã hóa cần cấu hình cho key.

- `KAFKA_PROCESS_ROLES`: Quy vai trò cho service.
    - **broker**
    - **controller**
        - controller sẽ bầu cử cho broker, broker đứng xem.

- `KAFKA_INTER_BROKER_LISTENER_NAME`: "BROKER" và `KAFKA_CONTROLLER_LISTENER_NAMES`: "CONTROLLER"
    - Cho Broker biết:
        - Muốn làm việc với broker khác đi qua cổng **BROKER**
        - Muốn làm việc với controller khác đi qua cổng **CONTROLLER**

- `KAFKA_CONTROLLER_QUORUM_VOTERS`: có cả ở service controller và broker. Đây là nơi khai tất cả các controller.
    - **Controller <-> Controller**: Sao lưu hồ sơ (metadata) để bầu leader.
    - **Broker <-> Controller**: Báo cáo cho controller biết còn sống, báo IP, port,...
    - Value:
        - **ID_controller**@**Port_controller** (1001@controller1:29091)

- `KAFKA_LISTENERS`: Những cổng mà broker mở cho người khác tiếp cận nó
    - **PLAINTEXT**
    - **BROKER**: theo port
    - **EXTERNAL**: theo port
    - Ko cần mở cho controller vì controller ko đến kiếm broker để làm việc (chỉ broker kiếm controller).

- `KAFKA_ADVERTISED_LISTENERS`: Danh thiếp, báo cho client biết cổng để giao tiếp với broker.

- `KAFKA_LOG_DIRS`: Chứa data của kafka.

- `KAFKA_JMX_PORT`: Port được đưa ra để phục vụ monitor.

---

### 2. Further
| Loại | Ý nghĩa |
|------|---------|
| DEBUG/TRACE | "Lắm lời" nhất, ghi lại từng bước nhỏ một |
| INFO | INFO: Thông báo bình thường (Ví dụ: "Tôi đã khởi động xong"). |
| WARN | Cảnh báo (Ví dụ: "Có gì đó hơi lạ nhưng tôi vẫn chạy được"). |
| ERROR | Lỗi (Ví dụ: "Hỏng rồi, tôi dừng đây"). |


- `KAFKA_LOG4J_LOGGERS`: "kafka.cluster=WARN,kafka.controller=WARN,kafka.coordinator=WARN,kafka.log=WARN,kafka.server=WARN,kafka.zookeeper=WARN,state.change.logger=WARN"
- `KAFKA_LOG4J_ROOT_LOGLEVEL`: Khai mức độ của log khi xem log container.
- `KAFKA_TOOLS_LOG4J_LOGLEVEL`: Khai mức độ log khi chạy lệnh.

> Việc set log level để hạn chế phình hệ thống, khi cần xem chi tiết sẽ chạy lệnh

- `KAFKA_OFFSETS_TOPIC_REPLICATION_FACTOR`: Số bản ghi của topic offset
- `KAFKA_OFFSETS_TOPIC_NUM_PARTITIONS`: Số partitions của topic offset

- `KAFKA_GROUP_INITIAL_REBALANCE_DELAY_MS`: Khoảng tgian ngưng để chia partitions cho consumer khi kafka start

- `KAFKA_TRANSACTION_STATE_LOG_MIN_ISR`: Số bản ghi tối thiểu để kafka xác nhận success.
- `KAFKA_TRANSACTION_STATE_LOG_REPLICATION_FACTOR`: Số bản ghi của data.
- `KAFKA_TRANSACTION_STATE_LOG_NUM_PARTITIONS`: Số partitions của data.

- `KAFKA_LOG_RETENTION_HOURS`: Nhiêu đó thời gian thì sẽ xóa data.
- `KAFKA_LOG_RETENTION_BYTES`: Nhiêu đó bytes thì sẽ xóa data.
- `KAFKA_MESSAGE_MAX_BYTES`: 1 message gửi bao nhiêu bytes.
- `KAFKA_MAX_REQUEST_SIZE`: quy định tổng dung lượng của một lần gửi.

**Lưu ý**:
- KAFKA_MAX_REQUEST_SIZE phải lớn hơn KAFKA_MESSAGE_MAX_BYTES.
- Nếu 1 lần gửi chỉ cho chở 1mb mà 1 tin nhắn 2mb là ko gửi được.
