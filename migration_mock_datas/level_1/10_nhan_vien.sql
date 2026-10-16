-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG NHÂN VIÊN (Level 1)
-- 2 Lễ tân kiêm thu ngân / thu hóa đơn
-- Phụ thuộc: tai_khoan
-- ============================================================================

INSERT INTO nhan_vien (tai_khoan_id, ma_nhan_vien, ho_ten, ngay_sinh, gioi_tinh, sdt, email, dia_chi, hinh_anh_url, chuc_vu, trang_thai)
VALUES
    ((SELECT id FROM tai_khoan WHERE username = 'letan_lan'),
     'NV001', 'Đỗ Thị Ngọc Lan', '1996-03-15', 'nu', '0981234001', 'ngoclan.letan@dentalclinic.vn',
     'Số 18 Thái Hà, Quận Đống Đa, Hà Nội', NULL,
     'le_tan', 'dang_lam_viec'),

    ((SELECT id FROM tai_khoan WHERE username = 'letan_hoa'),
     'NV002', 'Vũ Phương Hoa', '1998-07-22', 'nu', '0981234002', 'phuonghoa.letan@dentalclinic.vn',
     'Số 35 Cầu Giấy, Quận Cầu Giấy, Hà Nội', NULL,
     'le_tan', 'dang_lam_viec')
ON CONFLICT (ma_nhan_vien) DO NOTHING;
