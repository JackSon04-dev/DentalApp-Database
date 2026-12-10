# CƠ SỞ DỮ LIỆU HỆ THỐNG QUẢN LÝ PHÒNG KHÁM NHA KHOA (DENTALCARE)

## 1. Tổng quan kiến trúc Cơ sở dữ liệu
Hệ cơ sở dữ liệu được thiết kế và triển khai trên **PostgreSQL 16** theo mô hình **Kiến trúc Lai (Hybrid Architecture)**, kết hợp **Prisma ORM** cho khai báo cấu trúc & CRUD cơ bản và **SQL thuần (PL/pgSQL)** cho các đối tượng nâng cao:
- **Quy mô:** **25 bảng (Tables)**, **315 cột**, **35 khóa ngoại** (5 quan hệ 1–1, 30 quan hệ 1–N), phân chia thành **7 tầng phụ thuộc (Level 0 → Level 6)** để quản lý chặt chẽ thứ tự khởi tạo và chống tham chiếu vòng.
- **Chuẩn hóa & Toàn vẹn:** Đạt chuẩn **3NF** kết hợp 4 trường hợp phi chuẩn hóa có chủ đích để bảo toàn lịch sử (bản chụp thông tin thuốc, chốt đơn giá thời điểm thực hiện, dòng chi tiết hóa đơn tự mô tả, giá trị tổng hợp trên hóa đơn và bảng lương).
- **Bảo mật & Tuân thủ Y tế:** Tích hợp hệ thống ghi vết kiểm toán tự động (`audit_log`), khung nhìn che trường nhạy cảm (`vw_tai_khoan_an_toan`) và phân quyền đọc báo cáo tối thiểu (`nhakhoa_bao_cao`).

---

## 2. Cấu trúc thư mục mã nguồn

```text
DentalClinicDB/
├── schema.sql                  # File TỔNG duy nhất để import toàn bộ CSDL vào DB server
├── db_upgrade.sql              # File nâng cấp 41 đối tượng (dùng sau khi chạy Prisma init)
├── prisma/
│   └── schema.prisma           # Lược đồ Prisma (25 models) làm chuẩn kiểu dữ liệu cho Backend
├── migration_schemas/          # 25 bảng tách lẻ theo 7 tầng phụ thuộc (Level 0 -> 6)
│   ├── 00_init.sql
│   ├── level_0/                # 6 bảng danh mục nền tảng (tai_khoan, dich_vu, thuoc, ...)
│   ├── level_1/                # 7 bảng hồ sơ & chi tiết danh mục (san_pham, benh_nhan, bang_luong, ...)
│   ├── level_2/                # 3 bảng lịch biểu & phác đồ (khung_ca_lam_viec, ca_lam_viec, phac_do_dieu_tri)
│   ├── level_3/                # 1 bảng giao dịch lịch hẹn (lich_hen)
│   ├── level_4/                # 3 bảng bệnh án, hóa đơn & giai đoạn (ho_so_benh_an, hoa_don, giai_doan_phac_do)
│   ├── level_5/                # 4 bảng chi tiết điều trị, đơn thuốc, vật tư & chi tiết hóa đơn
│   └── level_6/                # 1 bảng chi tiết dòng đơn thuốc (chi_tiet_don_thuoc)
├── constraints/                # 10 ràng buộc CHECK + 3 ràng buộc EXCLUDE USING gist
├── index/                      # 11 chỉ mục B-Tree bổ sung + 2 chỉ mục GIN trigram (pg_trgm)
├── function/                   # 2 hàm báo cáo doanh thu + 2 hàm trigger + 1 hàm updated_at
├── store_procedure/            # Thủ tục sp_hoan_tat_thanh_toan (giao dịch nguyên tử)
├── view/                       # vw_doanh_thu_dich_vu, vw_tai_khoan_an_toan
├── roles/                      # Vai trò nhakhoa_bao_cao (NOLOGIN) và GRANT SELECT
├── trigger/                    # trg_lich_hen_trong_ca, 3 audit triggers, updated_at triggers
└── queries/                    # 17 truy vấn khai thác dữ liệu (Q1 - Q17)
```

---

## 3. Phân cấp 25 bảng theo 7 tầng (Level 0 → Level 6)

1. **Tầng 0 — Dữ liệu danh mục nền tảng (6 bảng):**
   `tai_khoan`, `dich_vu`, `thuoc`, `phac_do_mau`, `khuyen_mai`, `phong_dieu_tri`
2. **Tầng 1 — Hồ sơ đối tượng và chi tiết danh mục (7 bảng):**
   `san_pham`, `benh_nhan`, `nha_si`, `nhan_vien`, `giai_doan_phac_do_mau`, `audit_log`, `bang_luong`
3. **Tầng 2 — Lịch biểu và Kế hoạch điều trị dài hạn (3 bảng):**
   `khung_ca_lam_viec`, `ca_lam_viec`, `phac_do_dieu_tri`
4. **Tầng 3 — Giao dịch lịch hẹn (1 bảng):**
   `lich_hen`
5. **Tầng 4 — Bệnh án lâm sàng và Hạch toán viện phí (3 bảng):**
   `ho_so_benh_an`, `hoa_don`, `giai_doan_phac_do`
6. **Tầng 5 — Chi tiết thực thi lâm sàng và Tiêu hao kho (4 bảng):**
   `dich_vu_dieu_tri`, `don_thuoc`, `vat_tu_su_dung`, `chi_tiet_hoa_don`
7. **Tầng 6 — Chi tiết dòng đơn thuốc (1 bảng):**
   `chi_tiet_don_thuoc`

---

## 4. Các thành phần nâng cao của CSDL (41 đối tượng trong `db_upgrade.sql`)
- **Extensions (3):** `btree_gist`, `pg_trgm`, `pg_stat_statements` (kèm `uuid-ossp`).
- **Ràng buộc CHECK (10):** Kiểm soát miền giá trị không âm cho tiền/tồn kho/đơn giá, số lượng dương, giờ kết thúc > giờ bắt đầu, thứ trong tuần (2..8), khuyến mãi (`<= 100%`), tháng (`1..12`) và trạng thái bảng lương (`chua_chot`, `da_chot`, `da_chi_tra`).
- **Ràng buộc EXCLUDE USING gist (3):** Chống chồng giờ ca làm việc theo nha sĩ (`ex_ca_lam_viec_nha_si`), theo phòng (`ex_ca_lam_viec_phong`) và chống chồng giờ lịch hẹn còn hiệu lực (`ex_lich_hen_trung_gio` với `WHERE (ngay_huy IS NULL)`).
- **Chỉ mục (13 bổ sung + 2 cơ bản trên `thuoc`):** 11 chỉ mục B-Tree (trong đó có partial covering index `idx_hoa_don_da_thanh_toan` với `INCLUDE`) và 2 chỉ mục GIN trigram (`idx_thuoc_ten_thuoc_trgm`, `idx_thuoc_hoat_chat_trgm`).
- **Hàm lưu trữ (Functions):** `fn_doanh_thu_thuc_thu`, `fn_doanh_thu_theo_ngay`, `fn_lich_hen_trong_ca`, `fn_audit_ghi_vet`, `fn_cap_nhat_updated_at`.
- **Thủ tục lưu trữ (Stored Procedure):** `sp_hoan_tat_thanh_toan` (khóa dòng `hoa_don` và `lich_hen`, xử lý idempotent, trừ kho theo thứ tự `san_pham_id` tăng dần chống deadlock, đóng ca khám trong một giao dịch).
- **Khung nhìn (Views) & Vai trò (Role):** `vw_doanh_thu_dich_vu`, `vw_tai_khoan_an_toan` và vai trò `nhakhoa_bao_cao`.
- **Trình kích hoạt (Triggers):** `trg_lich_hen_trong_ca` (kiểm tra lịch hẹn nằm trong khung giờ ca làm việc) và 3 trình kích hoạt ghi vết kiểm toán (`trg_ho_so_benh_an_audit`, `trg_hoa_don_audit`, `trg_bang_luong_audit`).

---

## 5. Hướng dẫn Import vào Database Server

### Cách 1: Import toàn bộ bằng 1 file tổng duy nhất (Khuyến nghị cho PostgreSQL Server)
```bash
psql -U <postgres_user> -d <database_name> -f schema.sql
```

### Cách 2: Khởi tạo bằng Prisma Migrate + Nạp nâng cấp SQL
1. Dùng [schema.prisma](file:///d:/DentalClinicDB/prisma/schema.prisma) để tạo 25 bảng (`npx prisma migrate dev --name init`).
2. Chạy [db_upgrade.sql](file:///d:/DentalClinicDB/db_upgrade.sql) để nạp toàn bộ 41 đối tượng nâng cấp.

# Xem danh sách database hiện có
docker exec pg_crud_app psql -U admin -d postgres -c "\l"
# Xóa database crud_db (WITH (FORCE) tự ngắt các kết nối đang mở)
docker exec pg_crud_app psql -U admin -d postgres -c "DROP DATABASE IF EXISTS crud_db WITH (FORCE);"
# Tạo lại database trống
docker exec pg_crud_app psql -U admin -d postgres -c "CREATE DATABASE crud_db;"


# Copy file từ máy vào bên trong container 
docker cp schema.sql pg_crud_app:/tmp/schema.sql
docker cp seed_100k_row.sql pg_crud_app:/tmp/seed.sql

# Chạy file đó trong container bằng psql
docker exec -it pg_crud_app psql -U admin -d crud_db -v ON_ERROR_STOP=1 -f /tmp/schema.sql
#docker exec -it pg_crud_app psql -U admin -d crud_db -v ON_ERROR_STOP=1 -f /tmp/seed.sql

# Các câu query test
a. 10 lịch hẹn mới nhất 
SELECT lh.ma_lich_hen, bn.ho_ten AS benh_nhan, dv.ten_dich_vu,
       lh.ngay_hen, lh.gio_hen, lh.trang_thai
FROM lich_hen lh
JOIN benh_nhan bn ON bn.id = lh.benh_nhan_id
JOIN dich_vu dv   ON dv.id = lh.dich_vu_id
ORDER BY lh.ngay_hen DESC, lh.gio_hen DESC, lh.ma_lich_hen DESC
LIMIT 10;
b. Hóa đơn mới
SELECT ma_hoa_don, phuong_thuc_thanh_toan, so_tien_thanh_toan, ngay_thanh_toan
FROM hoa_don
WHERE trang_thai_thanh_toan = 'da_thanh_toan'
ORDER BY ngay_thanh_toan DESC, ma_hoa_don DESC
LIMIT 10;
c. Tổng doanh thu
SELECT COUNT(*) AS so_hoa_don_da_thu,
       SUM(so_tien_thanh_toan) AS tong_doanh_thu
FROM hoa_don
WHERE trang_thai_thanh_toan = 'da_thanh_toan';