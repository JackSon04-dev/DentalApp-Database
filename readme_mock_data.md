# TỔNG QUAN DỮ LIỆU MẪU (MOCK DATA OVERVIEW)

Tài liệu tóm lược cấu trúc dữ liệu nền tảng, các kịch bản luồng bệnh nhân và danh sách tài khoản thử nghiệm phục vụ kiểm thử hệ thống.

---

## 1. Dữ liệu nền tảng (Master Data)

- **Phòng điều trị (`phong_dieu_tri`):**  
  Bao gồm các phòng điều trị đa năng, phòng thẩm mỹ và phòng tiểu phẫu / cấy ghép vô trùng cao cấp.
- **Quy tắc phân loại Dịch vụ & Sản phẩm (`dich_vu` & `san_pham`):**  
  - *Dịch vụ điều trị thông thường* (Khám tổng quát, Lấy cao răng, Trám răng, Nhổ răng, Điều trị tủy, Tẩy trắng răng): Quản lý qua `chi_tiet_dich_vu` và ghi nhận trực tiếp vào `dich_vu_dieu_tri`.  
  - *Dịch vụ gắn liền với vật tư / sản phẩm* (Bọc răng sứ, Cấy ghép Implant, Niềng răng): Truy xuất trực tiếp từ danh mục `san_pham` và chỉ ghi nhận vào `vat_tu_su_dung` (không ghi vào `dich_vu_dieu_tri`).
- **Nhân sự (`nha_si` & `nhan_vien`):**  
  - Đội ngũ nha sĩ với đầy đủ các chuyên khoa: Phẫu thuật hàm mặt & Implant, Chỉnh nha - Niềng răng, Phục hình thẩm mỹ, Nội nha và Đa khoa tổng quát.  
  - Nhân viên lễ tân / thu ngân đảm nhận điều phối tiếp đón, check-in và thanh toán hóa đơn.
- **Phác đồ mẫu, Ca làm việc & Khuyến mãi:**  
  - Thiết lập sẵn các mẫu phác đồ điều trị dài hạn (Bọc sứ, Implant, Niềng răng).  
  - Phân bổ lịch trực luân phiên cho bác sĩ theo phòng điều trị.  
  - Chính sách khuyến mãi hỗ trợ cả hình thức giảm theo tỷ lệ (%) và giảm trừ tiền mặt trực tiếp.

---

## 2. Kịch bản luồng hoạt động bệnh nhân (Test Scenarios)

Hệ thống mô phỏng 4 kịch bản điều trị và hình thức thanh toán đặc trưng:

1. **Khám lẻ thông thường (Không theo phác đồ):**  
   - Bệnh nhân khám và hoàn tất các thủ thuật cơ bản trong ngày.  
   - Được kê đơn thuốc và xuất hóa đơn thanh toán một lần (không gắn mã phác đồ).

2. **Phác đồ Bọc răng sứ (Thanh toán theo từng đợt):**  
   - Bệnh nhân trải qua đầy đủ các giai đoạn (mài cùi, lắp mão sứ) và đã hoàn thành phác đồ.  
   - Hóa đơn được thanh toán chia nhỏ theo từng đợt tương ứng với từng giai đoạn hoàn thành.

3. **Phác đồ Cấy ghép Implant (Thanh toán trọn gói):**  
   - Bệnh nhân đang trong quá trình điều trị (đã cấy trụ, được kê đơn thuốc và đang chờ đến lịch tái khám cắt chỉ).  
   - Thanh toán trọn gói toàn bộ chi phí phác đồ ngay từ đợt đầu tiên; các giai đoạn tái khám tiếp theo không phát sinh hóa đơn mới.

4. **Phác đồ Niềng răng (Mới khởi tạo - Chờ khám):**  
   - Đã tạo phác đồ dài hạn và xác nhận lịch hẹn cho giai đoạn đầu tiên.  
   - Chưa đến thời điểm khám lâm sàng nên chưa phát sinh hồ sơ bệnh án và chưa có hóa đơn.

---

## 3. Danh sách tài khoản thử nghiệm (Test Accounts)

> **Mật khẩu dùng chung cho tất cả tài khoản:** `Password123@`

| Vai trò (Role) | Tên đăng nhập (Username) | Đối tượng đại diện | Mục đích kiểm thử chính |
| :--- | :--- | :--- | :--- |
| **admin** | `admin_system` | Quản trị viên hệ thống | Cấu hình danh mục, phân bổ ca trực, tra cứu nhật ký hệ thống (Audit Log) |
| **nhan_vien** | `letan_lan`<br>`letan_hoa` | Lễ tân / Thu ngân | Tiếp đón, check-in, thu hóa đơn khám lẻ, thanh toán theo đợt và thanh toán trọn gói |
| **nha_si** | `bs_quang`<br>`bs_nam`<br>`bs_lan`<br>`bs_tuananh`<br>`bs_haidang` | Nha sĩ các chuyên môn | Thực hiện khám lâm sàng, điều trị phác đồ (Implant, Bọc sứ, Niềng răng, Khám tổng quát) |
| **benh_nhan** | `bn_nguyenan` | Bệnh nhân khám lẻ | Kiểm tra kết quả khám độc lập, đơn thuốc và hóa đơn đơn lẻ |
| **benh_nhan** | `bn_lethibich` | Bệnh nhân bọc sứ | Kiểm tra tiến độ phác đồ đã hoàn thành và lịch sử thanh toán theo đợt |
| **benh_nhan** | `bn_trancuong` | Bệnh nhân Implant | Kiểm tra phác đồ thanh toán trọn gói và lịch hẹn tái khám |
| **benh_nhan** | `bn_hoangdung` | Bệnh nhân niềng răng | Kiểm tra lịch hẹn sắp tới và trạng thái phác đồ chờ khám |
