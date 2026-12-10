-- pgbench: GỌI RIÊNG LẺ TỪNG CÂU (mô phỏng backend tự làm, mỗi câu 1 vòng mạng)
-- Cùng logic với sp_hoan_tat_thanh_toan, BEGIN/ROLLBACK để dữ liệu không đổi
\set n random(90001, 100000)
\set p1 ((:n - 1) % 25) + 1
\set p2 :p1 + 25
BEGIN;
-- B1: khóa hóa đơn
SELECT * FROM hoa_don WHERE id = md5('HD' || :n)::uuid FOR UPDATE;
-- B1: khóa lịch hẹn (lich_hen_id vừa đọc được ở câu trên)
SELECT trang_thai FROM lich_hen WHERE id = md5('LH' || :n)::uuid FOR UPDATE;
-- B2: ghi nhận thanh toán
UPDATE hoa_don SET trang_thai_thanh_toan = 'da_thanh_toan', phuong_thuc_thanh_toan = 'chuyen_khoan', so_tien_thanh_toan = 500000, nhan_vien_id = md5('NV1')::uuid, ngay_thanh_toan = now(), updated_at = now() WHERE id = md5('HD' || :n)::uuid;
-- B2: còn đợt thanh toán khác không (dùng idx_hoa_don_lich_hen_id)
SELECT EXISTS (SELECT 1 FROM hoa_don WHERE lich_hen_id = md5('LH' || :n)::uuid AND id <> md5('HD' || :n)::uuid AND trang_thai_thanh_toan = 'chua_thanh_toan');
-- B3: gom vật tư cần trừ (dùng idx_vat_tu_su_dung_ho_so_id)
SELECT vt.san_pham_id, SUM(vt.so_luong)::int AS can_tru FROM vat_tu_su_dung vt JOIN ho_so_benh_an hs ON hs.id = vt.ho_so_id WHERE hs.lich_hen_id = md5('LH' || :n)::uuid GROUP BY vt.san_pham_id ORDER BY vt.san_pham_id;
-- B3: trừ kho từng sản phẩm
UPDATE san_pham SET so_luong_ton = so_luong_ton - 1, updated_at = now() WHERE id = md5('SP' || :p1)::uuid AND so_luong_ton >= 1;
UPDATE san_pham SET so_luong_ton = so_luong_ton - 2, updated_at = now() WHERE id = md5('SP' || :p2)::uuid AND so_luong_ton >= 2;
-- B4: đóng ca khám
UPDATE lich_hen SET trang_thai = 'hoan_thanh', updated_at = now() WHERE id = md5('LH' || :n)::uuid;
ROLLBACK;
