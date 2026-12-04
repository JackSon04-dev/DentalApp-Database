-- ============================================================================
-- 10 RÀNG BUỘC KIỂM TRA (CHECK CONSTRAINTS) - Mục 4.3.2.1 (Bảng 4.17)
-- Bảo vệ miền giá trị của tiền, số lượng, giờ, khuyến mãi và trạng thái bảng lương
-- ============================================================================

-- 1. Sản phẩm: tồn kho và giá bán không âm
ALTER TABLE san_pham
    ADD CONSTRAINT ck_san_pham_gia_ton
    CHECK (gia_ban >= 0 AND so_luong_ton >= 0 AND muc_ton_toi_thieu >= 0);

-- 2. Dịch vụ: giá dịch vụ không âm
ALTER TABLE dich_vu
    ADD CONSTRAINT ck_dich_vu_gia
    CHECK (gia >= 0);

-- 3. Hóa đơn: các cột số tiền không âm
ALTER TABLE hoa_don
    ADD CONSTRAINT ck_hoa_don_so_tien
    CHECK (tong_tien >= 0 AND giam_gia >= 0 AND phu_thu_chuyen_gia >= 0 AND so_tien_thanh_toan >= 0);

-- 4. Dịch vụ điều trị: số lượng dương, đơn giá không âm
ALTER TABLE dich_vu_dieu_tri
    ADD CONSTRAINT ck_dich_vu_dieu_tri_sl_gia
    CHECK (so_luong > 0 AND don_gia >= 0);

-- 5. Vật tư sử dụng: số lượng dương, đơn giá không âm
ALTER TABLE vat_tu_su_dung
    ADD CONSTRAINT ck_vat_tu_su_dung_sl_gia
    CHECK (so_luong > 0 AND don_gia >= 0);

-- 6. Ca làm việc: giờ kết thúc sau giờ bắt đầu
ALTER TABLE ca_lam_viec
    ADD CONSTRAINT ck_ca_lam_viec_gio
    CHECK (gio_ket_thuc > gio_bat_dau);

-- 7. Khung ca làm việc: giờ hợp lệ và thứ từ 2 đến 8
ALTER TABLE khung_ca_lam_viec
    ADD CONSTRAINT ck_khung_ca_gio_thu
    CHECK (gio_ket_thuc > gio_bat_dau AND thu_trong_tuan BETWEEN 2 AND 8);

-- 8. Lịch hẹn: giờ kết thúc dự kiến sau giờ hẹn
ALTER TABLE lich_hen
    ADD CONSTRAINT ck_lich_hen_gio
    CHECK (gio_ket_thuc_du_kien > gio_hen);

-- 9. Khuyến mãi: giá trị giảm, số lần dùng, ngày hợp lệ, phần trăm <= 100
ALTER TABLE khuyen_mai
    ADD CONSTRAINT ck_khuyen_mai_gia_tri
    CHECK (
        gia_tri_giam >= 0
        AND so_lan_da_su_dung >= 0
        AND ngay_ket_thuc >= ngay_bat_dau
        AND (loai_giam <> 'phan_tram' OR gia_tri_giam <= 100)
    );

-- 10. Bảng lương: tháng 1..12 và trạng thái nằm trong tập giá trị hợp lệ
ALTER TABLE bang_luong
    ADD CONSTRAINT ck_bang_luong_ky_trang_thai
    CHECK (
        thang BETWEEN 1 AND 12
        AND trang_thai IN ('chua_chot', 'da_chot', 'da_chi_tra')
    );
