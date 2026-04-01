# Data Warehouse Pipeline
## I. Project Overview
**Mục tiêu**

Dự án này nhằm mục tiêu thiết kế và xây dựng một hệ thống **Data Warehouse**, Dashboard chuyên biệt cho ngành hàng F&B. Hệ thống tập trung hóa dữ liệu từ nhiều nguồn, cung cấp một "Single Source of Truth" phục vụ báo cáo phân tích (BI) cũng như ra quyết định chiến lược.

**Yêu cầu**
- Dữ liệu bán hàng: Theo nhà hàng, ngày, theo bill, theo món, theo nhóm, theo giờ, theo nhân viên,...
- Dữ liệu thanh toán: Theo đối tác, theo loại thanh toán, theo hình thức thanh toán,...
- Dữ liệu giảm giá: Theo nhóm chương trình giảm giá, theo tên chương trình
- Dữ liệu hoá đơn: Theo đơn vị HĐĐT, thông tin chi tiết hoá đơn (MST, Số HĐ, Ngày, Ký hiệu, mẫu)
- Dữ liệu khách hàng: Tên KH, Nhóm KH, độ tuổi, giới tính,...

---

**Input**: Dữ liệu từ hệ sinh thái Dcorp.

---

**Output**:
- Data Warehouse
- Dashboard 

---

**High Level Architecture**

![alt text](images/high-level.png)
## II. Data
### 1. Bus Matrix
![alt text](images/bus_matrix.png)

## III. Engineer
### 1. Ingestion

![alt text](images/ingestion-high-level.png)

Luồng dữ liệu được trích xuất từ các hệ thống nguồn và đưa vào Data Lake thông qua quy trình Ingestion.

---

#### 1.1. Change Data Capture & Data Streaming Platform

---

**CDC**

Có 2 phương pháp CDC đề xuất:

| Tiêu chí | SQL-based | Log-based |
| :--- | :--- | :--- |
| **Cơ chế** | Truy vấn cột `created_at`, `updated_at` | Đọc Transaction Logs qua Debezium |
| **Real-time** | Độ trễ cao (tùy tần suất quét) | Real-time |
| **Xử lý Xóa** | Không theo dõi được dữ liệu bị xóa | Theo dõi được lệnh DELETE |
| **Độ khó** | Đơn giản, dễ triển khai | Phức tạp, cần hạ tầng Kafka |

> Ở dự án này sẽ sử dụng phương pháp **Log-based CDC** nhằm đảm bảo không bỏ sót dữ liệu bị xóa.

---

**Kafka**

![alt text](images/kafka-high-level.png)

- Biến dữ liệu tĩnh thành động - thay vì chờ quét database theo giờ, Kafka sẽ đẩy dữ liệu ngay khi có thay đổi.

- Nơi tập trung dữ liệu từ các nguồn và phân phối lại cho các đích.

---

#### 1.2. Data Lake
Dữ liệu trích xuất sẽ được lưu trữ tại **MinIO** trước khi đưa vào các tầng xử lý tiếp theo.

![alt text](images/minio.png)

**Lí do lựa chọn MinIO:**
- **Open Source:** Tối ưu chi phí và khả năng tùy biến.
- **S3 Standard:** Tương thích hoàn toàn với S3 API, dễ dàng tích hợp.
- **Tính linh hoạt:** Hỗ trợ mọi định dạng dữ liệu (Structured, Semi-structured, Unstructured).
- **Khả năng mở rộng:** Dễ dàng scale-up theo nhu cầu tăng trưởng dữ liệu.
