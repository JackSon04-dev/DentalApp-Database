-- ============================================================================
-- SEED DỮ LIỆU KIỂM THỬ HIỆU NĂNG - DentalClinicDB
-- Chạy SAU schema.sql, trên một database RIÊNG cho benchmark (vd: dentalclinic_bench)
-- CẢNH BÁO: file này XÓA SẠCH dữ liệu các bảng nghiệp vụ trước khi nạp.
--
-- Khối lượng:
--   20 nha sĩ, 10 nhân viên, 10 phòng, 10 dịch vụ, 50 sản phẩm (vật tư)
--   20.000 bệnh nhân
--   12.500 ca làm việc (625 ngày x 2 ca x 10 phòng), không chồng giờ
--   100.000 lịch hẹn (8 lịch/ca, mỗi lịch 30 phút)
--   100.000 hồ sơ bệnh án, 100.000 hóa đơn
--   200.000 dòng vật tư sử dụng (2 vật tư/hồ sơ)
--   => khoảng 530.000 dòng
--
-- Lịch hẹn 1..90.000     : đã hoàn thành, hóa đơn đã thanh toán (dữ liệu lịch sử)
-- Lịch hẹn 90.001..100.000: đã xác nhận, hóa đơn CHƯA thanh toán (dùng để benchmark)
--
-- Mọi khóa chính được sinh xác định bằng md5(tiền_tố || số_thứ_tự)::uuid
-- để script benchmark biết trước id mà không cần tra cứu.
-- ============================================================================

-- 0. Dọn dữ liệu cũ
TRUNCATE TABLE vat_tu_su_dung, chi_tiet_hoa_don, dich_vu_dieu_tri,
               chi_tiet_don_thuoc, don_thuoc, giai_doan_phac_do,
               hoa_don, ho_so_benh_an, lich_hen, phac_do_dieu_tri,
               ca_lam_viec, khung_ca_lam_viec, bang_luong, audit_log,
               nhan_vien, nha_si, benh_nhan, san_pham,
               phong_dieu_tri, dich_vu, tai_khoan
RESTART IDENTITY CASCADE;

-- 1. Tài khoản cho nha sĩ và nhân viên
INSERT INTO tai_khoan (id, username, password_hash, loai_tai_khoan)
SELECT md5('TK_NS' || i)::uuid, 'nhasi' || i, 'x', 'nha_si'
FROM generate_series(1, 20) i
UNION ALL
SELECT md5('TK_NV' || i)::uuid, 'nhanvien' || i, 'x', 'nhan_vien'
FROM generate_series(1, 10) i;

-- 2. Nha sĩ (20)
INSERT INTO nha_si (id, tai_khoan_id, ma_nha_si, ho_ten, chuyen_khoa)
SELECT md5('NS' || i)::uuid, md5('TK_NS' || i)::uuid,
       'NS' || lpad(i::text, 4, '0'), 'Nha sĩ ' || i, 'Tổng quát'
FROM generate_series(1, 20) i;

-- 3. Nhân viên (10)
INSERT INTO nhan_vien (id, tai_khoan_id, ma_nhan_vien, ho_ten, chuc_vu)
SELECT md5('NV' || i)::uuid, md5('TK_NV' || i)::uuid,
       'NV' || lpad(i::text, 4, '0'), 'Nhân viên ' || i, 'le_tan'
FROM generate_series(1, 10) i;

-- 4. Phòng điều trị (10)
INSERT INTO phong_dieu_tri (id, ma_phong, ten_phong)
SELECT md5('PH' || i)::uuid, 'P' || lpad(i::text, 2, '0'), 'Phòng ' || i
FROM generate_series(1, 10) i;

-- 5. Dịch vụ (10)
INSERT INTO dich_vu (id, ma_dich_vu, ten_dich_vu, gia, thoi_gian_du_kien_phut)
SELECT md5('DV' || i)::uuid, 'DV' || lpad(i::text, 3, '0'),
       'Dịch vụ ' || i, 200000 * i, 30
FROM generate_series(1, 10) i;

-- 6. Sản phẩm / vật tư (50) - tồn kho rất lớn để benchmark không bao giờ thiếu
INSERT INTO san_pham (id, ma_san_pham, ten_san_pham, loai, don_vi_tinh,
                      gia_ban, so_luong_ton, muc_ton_toi_thieu)
SELECT md5('SP' || i)::uuid, 'SP' || lpad(i::text, 4, '0'),
       'Vật tư ' || i, 'vat_tu', 'Cái', 10000 * i, 1000000000, 10
FROM generate_series(1, 50) i;

-- 7. Bệnh nhân (20.000)
INSERT INTO benh_nhan (id, ma_benh_nhan, ho_ten, ngay_sinh, gioi_tinh, sdt)
SELECT md5('BN' || i)::uuid, 'BN' || lpad(i::text, 6, '0'),
       'Bệnh nhân ' || i,
       date '1960-01-01' + (i % 15000),
       CASE WHEN i % 2 = 0 THEN 'Nam' ELSE 'Nu' END,
       '09' || lpad(i::text, 8, '0')
FROM generate_series(1, 20000) i;

-- 8. Ca làm việc (12.500)
--   Mỗi ngày 20 ca: ca sáng 08:00-12:00 (nha sĩ 1..10), ca chiều 13:00-17:00 (nha sĩ 11..20)
--   mỗi ca một phòng => không vi phạm 2 ràng buộc EXCLUDE
INSERT INTO ca_lam_viec (id, nha_si_id, phong_dieu_tri_id, ngay, gio_bat_dau, gio_ket_thuc)
SELECT md5('CA' || c)::uuid,
       md5('NS' || (buoi * 10 + phong))::uuid,
       md5('PH' || phong)::uuid,
       date '2025-01-01' + (c - 1) / 20,
       CASE WHEN buoi = 0 THEN time '08:00' ELSE time '13:00' END,
       CASE WHEN buoi = 0 THEN time '12:00' ELSE time '17:00' END
FROM generate_series(1, 12500) c,
LATERAL (SELECT ((c - 1) % 20) / 10 AS buoi, (c - 1) % 10 + 1 AS phong) x;

-- 9. Lịch hẹn (100.000) - 8 lịch liên tiếp 30 phút trong mỗi ca
--   Trigger trg_lich_hen_trong_ca và EXCLUDE ex_lich_hen_trung_gio vẫn được kiểm tra
INSERT INTO lich_hen (id, ma_lich_hen, benh_nhan_id, ca_lam_viec_id, dich_vu_id,
                      ngay_hen, gio_hen, gio_ket_thuc_du_kien, trang_thai)
SELECT md5('LH' || n)::uuid,
       'LH' || lpad(n::text, 6, '0'),
       md5('BN' || ((n - 1) % 20000 + 1))::uuid,
       md5('CA' || c)::uuid,
       md5('DV' || ((n - 1) % 10 + 1))::uuid,
       date '2025-01-01' + (c - 1) / 20,
       t0 + j * interval '30 minutes',
       t0 + (j + 1) * interval '30 minutes',
       CASE WHEN n <= 90000 THEN 'hoan_thanh' ELSE 'da_xac_nhan' END
FROM generate_series(1, 100000) n,
LATERAL (SELECT (n - 1) / 8 + 1 AS c, (n - 1) % 8 AS j) a,
LATERAL (SELECT CASE WHEN ((c - 1) % 20) / 10 = 0
                     THEN time '08:00' ELSE time '13:00' END AS t0) b;

-- 10. Hồ sơ bệnh án (100.000) - 1 hồ sơ / lịch hẹn
INSERT INTO ho_so_benh_an (id, ma_ho_so, lich_hen_id, chan_doan, ngay_kham)
SELECT md5('HS' || n)::uuid, 'HS' || lpad(n::text, 6, '0'),
       md5('LH' || n)::uuid, 'Chẩn đoán mẫu',
       date '2025-01-01' + ((n - 1) / 8) / 20
FROM generate_series(1, 100000) n;

-- 11. Hóa đơn (100.000) - 1 hóa đơn / lịch hẹn
INSERT INTO hoa_don (id, ma_hoa_don, lich_hen_id, nhan_vien_id,
                     phuong_thuc_thanh_toan, trang_thai_thanh_toan,
                     tong_tien, so_tien_thanh_toan, ngay_lap, ngay_thanh_toan)
SELECT md5('HD' || n)::uuid,
       'HD' || lpad(n::text, 6, '0'),
       md5('LH' || n)::uuid,
       CASE WHEN n <= 90000 THEN md5('NV' || ((n - 1) % 10 + 1))::uuid END,
       CASE WHEN n <= 90000 THEN 'tien_mat' END,
       CASE WHEN n <= 90000 THEN 'da_thanh_toan' ELSE 'chua_thanh_toan' END,
       tien,
       CASE WHEN n <= 90000 THEN tien ELSE 0 END,
       d::timestamptz,
       CASE WHEN n <= 90000 THEN (d + time '17:00')::timestamptz END
FROM generate_series(1, 100000) n,
LATERAL (SELECT date '2025-01-01' + ((n - 1) / 8) / 20 AS d,
                (200000 * ((n - 1) % 10 + 1))::numeric AS tien) x;

-- 12. Vật tư sử dụng (200.000) - mỗi hồ sơ dùng 2 vật tư khác nhau
--   vật tư thứ nhất: SP 1..25 (số lượng 1), vật tư thứ hai: SP 26..50 (số lượng 2)
INSERT INTO vat_tu_su_dung (ho_so_id, san_pham_id, so_luong, don_gia)
SELECT md5('HS' || n)::uuid, md5('SP' || ((n - 1) % 25 + 1))::uuid, 1, 10000
FROM generate_series(1, 100000) n
UNION ALL
SELECT md5('HS' || n)::uuid, md5('SP' || ((n - 1) % 25 + 26))::uuid, 2, 20000
FROM generate_series(1, 100000) n;

-- 13. Bảo đảm 2 chỉ mục cần đo đang tồn tại, rồi cập nhật thống kê
CREATE INDEX IF NOT EXISTS idx_hoa_don_lich_hen_id     ON hoa_don (lich_hen_id);
CREATE INDEX IF NOT EXISTS idx_vat_tu_su_dung_ho_so_id ON vat_tu_su_dung (ho_so_id);

ANALYZE;

-- 14. Kiểm tra số dòng
SELECT 'benh_nhan' AS bang, count(*) FROM benh_nhan
UNION ALL SELECT 'ca_lam_viec',    count(*) FROM ca_lam_viec
UNION ALL SELECT 'lich_hen',       count(*) FROM lich_hen
UNION ALL SELECT 'ho_so_benh_an',  count(*) FROM ho_so_benh_an
UNION ALL SELECT 'hoa_don',        count(*) FROM hoa_don
UNION ALL SELECT 'vat_tu_su_dung', count(*) FROM vat_tu_su_dung;