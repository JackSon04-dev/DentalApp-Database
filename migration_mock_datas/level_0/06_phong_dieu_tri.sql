-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG PHÒNG ĐIỀU TRỊ (Level 0)
-- 3 phòng điều trị đa năng, đáp ứng toàn bộ 10 dịch vụ
-- ============================================================================

INSERT INTO phong_dieu_tri (ma_phong, ten_phong, trang_thai, ghi_chu)
VALUES
    ('P101', 'Phòng Nha Khoa 01 (Tầng 1)', 'san_sang',
     'Phòng khám & điều trị đa năng 01, ghế nha khoa tiêu chuẩn trang bị đầy đủ dụng cụ khám, trám, tủy, nhổ'),

    ('P102', 'Phòng Nha Khoa 02 (Tầng 1)', 'san_sang',
     'Phòng khám & điều trị đa năng 02, ghế nha khoa thẩm mỹ tích hợp máy tẩy trắng và lấy dấu khớp cắn'),

    ('P201', 'Phòng Nha Khoa 03 (Tầng 2)', 'san_sang',
     'Phòng khám & điều trị đa năng 03, hệ thống vô trùng cao cấp phục vụ cấy ghép Implant và tiểu phẫu')
ON CONFLICT (ma_phong) DO UPDATE SET
    ten_phong = EXCLUDED.ten_phong,
    trang_thai = EXCLUDED.trang_thai,
    ghi_chu = EXCLUDED.ghi_chu;
