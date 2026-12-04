-- ============================================================================
-- 11 CHỈ MỤC B-TREE BỔ SUNG - Mục 4.3.3.1 (Bảng 4.20)
-- Đặt trên khóa ngoại của các bảng giao dịch lớn và các cột lọc/sắp xếp nóng
-- ============================================================================

-- 1. Lịch sử lịch hẹn của một bệnh nhân, mới nhất trước
CREATE INDEX idx_lich_hen_benh_nhan_ngay
    ON lich_hen (benh_nhan_id, ngay_hen DESC);

-- 2. Các lịch hẹn trong một ca; kiểm tra khóa ngoại
CREATE INDEX idx_lich_hen_ca_lam_viec_id
    ON lich_hen (ca_lam_viec_id);

-- 3. Danh sách lịch hẹn trong ngày theo trạng thái
CREATE INDEX idx_lich_hen_ngay_trang_thai
    ON lich_hen (ngay_hen, trang_thai);

-- 4. Ca làm việc theo ngày và theo bác sĩ
CREATE INDEX idx_ca_lam_viec_ngay_nha_si
    ON ca_lam_viec (ngay, nha_si_id);

-- 5. Hóa đơn của một lịch hẹn; đếm các đợt thanh toán còn lại
CREATE INDEX idx_hoa_don_lich_hen_id
    ON hoa_don (lich_hen_id);

-- 6. Chỉ mục một phần kèm INCLUDE cho báo cáo doanh thu thực thu (Index-Only Scan)
CREATE INDEX idx_hoa_don_da_thanh_toan
    ON hoa_don (ngay_thanh_toan)
    INCLUDE (so_tien_thanh_toan, phuong_thuc_thanh_toan)
    WHERE (trang_thai_thanh_toan = 'da_thanh_toan');

-- 7. Các dòng chi tiết của một hóa đơn
CREATE INDEX idx_chi_tiet_hoa_don_hoa_don_id
    ON chi_tiet_hoa_don (hoa_don_id);

-- 8. Dịch vụ đã thực hiện trong một hồ sơ bệnh án
CREATE INDEX idx_dich_vu_dieu_tri_ho_so_id
    ON dich_vu_dieu_tri (ho_so_id);

-- 9. Vật tư đã dùng trong một hồ sơ; gom số lượng khi trừ kho
CREATE INDEX idx_vat_tu_su_dung_ho_so_id
    ON vat_tu_su_dung (ho_so_id);

-- 10. Các dòng thuốc của một đơn
CREATE INDEX idx_chi_tiet_don_thuoc_don_thuoc_id
    ON chi_tiet_don_thuoc (don_thuoc_id);

-- 11. Lịch sử thay đổi của một bản ghi trong nhật ký kiểm toán, mới nhất trước
CREATE INDEX idx_audit_log_bang_ban_ghi
    ON audit_log (bang_bi_thay_doi, ban_ghi_id, thoi_diem DESC);
