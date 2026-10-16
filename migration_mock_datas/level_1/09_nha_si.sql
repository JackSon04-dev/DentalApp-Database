-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG NHA SĨ (Level 1)
-- 5 bác sĩ có thể khám và điều trị toàn bộ 10 dịch vụ
-- chuyen_khoa đóng vai trò là thông tin giới thiệu chuyên môn/thế mạnh
-- Phụ thuộc: tai_khoan
-- ============================================================================

INSERT INTO nha_si (tai_khoan_id, ma_nha_si, ho_ten, ngay_sinh, gioi_tinh, sdt, email, dia_chi, hinh_anh_url, chuyen_khoa, gioi_thieu, so_giay_phep, trang_thai)
VALUES
    ((SELECT id FROM tai_khoan WHERE username = 'bs_quang'),
     'NS001', 'BSCKII. Trần Minh Quang', '1978-04-12', 'nam', '0912345601', 'bsquang@dentalclinic.vn',
     'Số 15 Phố Huế, Quận Hai Bà Trưng, Hà Nội', NULL,
     'Phẫu thuật hàm mặt & Cấy ghép Implant chuyên sâu',
     'Hơn 20 năm kinh nghiệm phẫu thuật hàm mặt và phục hình cấy ghép Implant chuyên sâu, tu nghiệp tại CHLB Đức. Đảm nhiệm toàn diện các dịch vụ phẫu thuật và điều trị nha khoa.',
     'CCHN-00124/BYT', 'dang_lam_viec'),

    ((SELECT id FROM tai_khoan WHERE username = 'bs_nam'),
     'NS002', 'ThS.BS. Nguyễn Hoàng Nam', '1985-09-18', 'nam', '0912345602', 'bsnam@dentalclinic.vn',
     'Số 88 Láng Hạ, Quận Đống Đa, Hà Nội', NULL,
     'Chỉnh nha - Niềng răng & Khớp cắn chuyên sâu',
     'Thạc sĩ Chuyên khoa Chỉnh nha Đại học Y Hà Nội, chứng chỉ quốc tế Invisalign Diamond Provider. Khám và điều trị toàn diện 10 dịch vụ của phòng khám.',
     'CCHN-00289/BYT', 'dang_lam_viec'),

    ((SELECT id FROM tai_khoan WHERE username = 'bs_lan'),
     'NS003', 'BSCKI. Lê Thị Mai Lan', '1988-12-05', 'nu', '0912345603', 'bslan@dentalclinic.vn',
     'Số 26 Kim Mã, Quận Ba Đình, Hà Nội', NULL,
     'Phục hình Thẩm mỹ & Thiết kế nụ cười Smile Design',
     'Chuyên gia phục hình răng sứ thẩm mỹ, dán sứ Veneer bảo tồn và nha khoa thẩm mỹ. Đảm nhiệm toàn diện các dịch vụ khám và điều trị tại phòng khám.',
     'CCHN-00351/BYT', 'dang_lam_viec'),

    ((SELECT id FROM tai_khoan WHERE username = 'bs_tuananh'),
     'NS004', 'BS. Phạm Tuấn Anh', '1990-06-22', 'nam', '0912345604', 'bstuananh@dentalclinic.vn',
     'Số 102 Hoàng Cầu, Quận Đống Đa, Hà Nội', NULL,
     'Nội nha (Điều trị tủy vi phẫu) & Nha khoa Tổng quát',
     'Bác sĩ chuyên sâu điều trị nội nha vi phẫu bảo tồn răng thật, trám răng thẩm mỹ và điều trị nha chu. Thực hiện toàn diện các ca khám và điều trị trong hệ thống.',
     'CCHN-00412/BYT', 'dang_lam_viec'),

    ((SELECT id FROM tai_khoan WHERE username = 'bs_haidang'),
     'NS005', 'BS. Vũ Hải Đăng', '1992-10-30', 'nam', '0912345605', 'bshaidang@dentalclinic.vn',
     'Số 55 Nguyễn Chí Thanh, Quận Đống Đa, Hà Nội', NULL,
     'Nha khoa Tổng quát, Tiểu phẫu & Nha khoa Trẻ em',
     'Bác sĩ năng động, tay nghề cao trong nhổ răng khôn không đau, điều trị nha khoa dự phòng và trẻ em. Đáp ứng toàn bộ các dịch vụ lâm sàng của phòng khám.',
     'CCHN-00508/BYT', 'dang_lam_viec')
ON CONFLICT (ma_nha_si) DO NOTHING;
