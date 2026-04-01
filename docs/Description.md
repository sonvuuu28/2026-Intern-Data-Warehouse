# PaymentHubDB
PaymentHub là một microservice xử lý các giao dịch thanh toán trong hệ sinh thái Dcorp.

- **Chức năng:** Tích hợp với các đối tác thanh toán và cung cấp API chuẩn hóa cho các ứng dụng POS/Web. (Giảm sự lặp lại tích hợp với các đối tác với từng ứng dụng)
- **Vai trò:** Trung gian xử lý, lưu trữ transaction và hỗ trợ đối soát.

---
### Flow thanh toán

1. **Gửi yêu cầu**: POS gọi API PaymentHub để yêu cầu thanh toán cho `OrderId`
2. **Tạo giao dịch**: PaymentHub tạo bản ghi trong bảng `Transaction`, ghi nhận `Amount` và `AppId`
3. **Gọi đối tác**: PaymentHub lấy thông tin kết nối (Key, Secret) từ PartnerInfo để gọi sang đối tác.
4. **Nhận kết quả**: Đối tác trả về kết quả thanh toán cho PaymentHub
5. **Cập nhật trạng thái**: Nhận kết quả từ Partner, cập nhật `Status` và `RefMessage` (thông báo lỗi/thành công).
6. **Đối soát**: hệ thống tổng hợp dữ liệu vào bảng `ReconciliationReports`.

--- 
### Thực thể & Quan hệ
- **Transaction** (Giao dịch): Thực thể trung tâm nhất. Lưu mọi biến động dòng tiền, trạng thái (`TransStatusId`) và liên kết với Order, Terminal.
- **Order** (Đơn hàng): Lưu thông tin gốc của hóa đơn bán hàng cần được thanh toán.
- **PartnerInfo** (Cấu hình đối tác): Lưu trữ các bộ khóa giao tiếp (Key1 -> Key6). Đây là nơi cấu hình linh hoạt cho từng đối tác mà không cần sửa code.
- **Cơ cấu tổ chức** (Master Data): Corporation -> Restaurant. Giúp phân loại dòng tiền theo cấp bậc từ tập đoàn xuống từng máy lẻ.
- **ReconciliationReports** (Báo cáo đối soát): Nơi chứa dữ liệu đã được tổng hợp để khớp lệnh với ngân hàng/đối tác.
- **Concept**: Mô hình kinh doanh
- **Region**: Khu vực
- **Employee**: Nhân viên. 

---
### `Mục tiêu làm fact của PaymentHubDB`
- Hiểu thói quen thanh toán phức tạp của khách hàng.
- Giúp Marketing biết khách hàng thích, xu hướng "combo" thanh toán nào nhất.
- Đo lường 1 tgian thanh toán của 1 đơn hàng là bao lâu, có điểm nghẽn nào ko.
- Nguồn giảm giá nào đang thu hút được khách nhất
- Giúp cho các nhà hàng nhận biết được đối tác nào đáng để đầu tư, thương lượng.

---
`Câu hỏi`
- Suppliers là gì? Có phải là khi restaurant mua hàng của suppliers thì restaurant thanh toán cho suppliers cũng gọi paymenthub luôn hả?
- Suppliers cũng được xem là 1 Org luôn hả?

- Organizations có phải là Corporations ko? Theo như hiểu để tối ưu truy vấn paymenthub cũng sẽ lưu Org từ MasterData vào Paymenthub luôn?

- Restaurant và Store liên quan gì nhau ko? Hay giống nhau và 1 thằng trỏ về masterdata?

- Org bao gồm là các partner cung cấp thanh toán, suppliers ?

- Employee, Ở đây nhân viên kô thấy dính dáng gì đến các giao dịch. Khả năng ko phải là 1 dim?

- Order và Transaction có liên hệ gì với nhau?

![alt text](image.png)

--- 

# SkyInvoiceDB
SkyInvoice chịu trách nhiệm chuyển đổi các biên lai bán hàng (Receipts) thành Hóa đơn điện tử (E-Invoice) có giá trị pháp lý.

Có 2 dạng khách hàng khi mua hàng tại nhà hàng, 1 là cá nhân, 2 là doanh nghiệp 

--- 
### Thực thể & Quan hệ
- **Invoice**: Hóa đơn điện tử đã phát hành.
- **Invoice Items**: Chi tiết các mặt hàng trong hóa đơn.

---
### `Mục tiêu làm fact của SkyInvoiceDB`
- Hiểu được món gì đang tạo doanh thu, khai thác triệt để sản phẩm kinh doanh. 
- Marketing có thể biết được doanh nghiệp nào thường lui đến quán
- Theo dõi và dự báo số thuế phải nộp.
- Xác định nhà hàng có tỷ lệ hủy hóa đơn bất thường.

---

# SkyOrderDB
Có 2 ứng dùng sử dụng DB này
- SkyOrder Webman: Ứng dụng quản lý order tại nhà hàng
- SkyOrder Webapp: QR 


### Flow Order
- **Tiếp nhận**: Khách hàng đến quán quét mã hoặc nhân viên order, tạo ra Carts, CartItems, CartModifiers.
- **Chốt đơn**: Cart biến thành Order.

### Thực thể & Quan hệ
- **Cart**: ko có ý nghĩa cho DWH sẽ bỏ nó
- **Order**: để lưu thông tin đơn hàng
- **OrderItems**: Chi tiết các món trong đơn hàng
- **OrderStatusHistory**: Theo dõi quy trình hiển thị
- **Bookings**: Đặt bàn

D:\Intern\Dcorp\SkyOrder\back-end\skyorder-api\Libraries\Core\Domain\Orders\OrderStatus.cs

```C#
namespace Dcorp.Core.Domain.Orders
{
    public enum OrderStatus
    {
        New,
        Preparing,
        Ready,
        InDelivery,
        Completed,
        Cancelled
    }
}
```

---

### `Mục tiêu làm fact của SkyOrderDB`
- Đo lường tgian vận hành của nhà hàng đối với đơn hàng
- Giờ nào, bàn nào mang lại nhiều đơn, để chủ nhà hàng tối ưu được ko gian
- Phân tích dữ liệu từ Bookings để dự báo lượng khách
- Xem tỷ lệ bị hủy đơn của shipper, của nhà hàng.