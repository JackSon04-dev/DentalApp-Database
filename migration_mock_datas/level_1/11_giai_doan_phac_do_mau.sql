-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG GIAI ĐOẠN PHÁC ĐỒ MẪU (Level 1)
-- Các bước giai đoạn trong 3 template phác đồ mẫu: Implant, Niềng răng, Bọc sứ
-- Phụ thuộc: phac_do_mau
-- Lưu ý: ten_dich_vu chỉ lưu text tên dịch vụ định hướng lâm sàng
-- ============================================================================

INSERT INTO giai_doan_phac_do_mau (phac_do_mau_id, buoc_so, ten_giai_doan, ten_dich_vu, mo_ta, thoi_gian_nghi_giua_buoc)
VALUES
    -- 1. Phác đồ mẫu Cấy ghép Implant (PDM_IMPLANT) - 3 bước
    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_IMPLANT'),
     1, 'Khảo sát CT 3D & Phẫu thuật cấy trụ Implant',
     'Trồng răng Implant',
     'Chụp phim CT ConeBeam 3D, lập kế hoạch định vị máng hướng dẫn và cấy ghép trụ titanium vào xương hàm',
     'Nghỉ 7 ngày (cắt chỉ phẫu thuật)'),

    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_IMPLANT'),
     2, 'Tái khám cắt chỉ & Chờ tích hợp xương hàm',
     'Trồng răng Implant',
     'Kiểm tra vết thương, cắt chỉ phẫu thuật và theo dõi quá trình lành thương, tích hợp xương',
     'Chờ 4 tuần (tích hợp xương Straumann)'),

    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_IMPLANT'),
     3, 'Lấy dấu, gắn Abutment & Lắp mão sứ hoàn thiện',
     'Trồng răng Implant',
     'Mở nắp lành thương, gắn khớp nối Abutment, lấy dấu phục hình và gắn cố định mão răng sứ lên trụ',
     'Hoàn tất phác đồ'),

    -- 2. Phác đồ mẫu Niềng răng cố định 2 hàm (PDM_NIENGRANG) - 4 bước
    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_NIENGRANG'),
     1, 'Khám khớp cắn, lấy dấu & Gắn mắc cài 2 hàm',
     'Niềng răng',
     'Khám lâm sàng, chụp phim Cephalo/Panorama, lấy dấu mẫu hàm kỹ thuật số và gắn bộ mắc cài 2 hàm',
     'Nghỉ 3 - 4 tuần (tái khám siết lực đợt 1)'),

    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_NIENGRANG'),
     2, 'Tinh chỉnh khớp cắn & Thay thun / Dây cung đợt 1',
     'Niềng răng',
     'Kiểm tra độ di chuyển răng, thay dây cung NiTi kích hoạt nhiệt và thay thun chuỗi đóng khoảng',
     'Nghỉ 3 - 4 tuần (tái khám siết lực đợt 2)'),

    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_NIENGRANG'),
     3, 'Siết lực đóng khoảng & Tinh chỉnh trục răng đợt 2',
     'Niềng răng',
     'Thay dây cung thép Stainless Steel, kích hoạt lò xo kéo đóng khoảng nhổ răng và chỉnh trục thân răng',
     'Nghỉ 3 - 4 tuần (tinh chỉnh khớp cắn & tháo mắc cài)'),

    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_NIENGRANG'),
     4, 'Tháo mắc cài, vệ sinh & Bàn giao hàm duy trì',
     'Niềng răng',
     'Tháo gỡ toàn bộ hệ thống mắc cài, đánh bóng bề mặt men răng và bàn giao máng duy trì chống tái phát',
     'Tái khám kiểm tra hàm duy trì sau 3 tháng'),

    -- 3. Phác đồ mẫu Bọc răng sứ thẩm mỹ (PDM_BOCSU) - 2 bước
    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_BOCSU'),
     1, 'Mài cùi răng sinh học, lấy dấu & Gắn răng tạm',
     'Bọc răng sứ',
     'Gây tê, mài cùi răng sinh học theo tỷ lệ an toàn, lấy dấu cao su chính xác và gắn răng tạm bảo vệ',
     'Nghỉ 3 ngày (chờ Labo chế tác mão sứ)'),

    ((SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_BOCSU'),
     2, 'Thử sườn, gắn cố định mão răng sứ & Chỉnh khớp cắn',
     'Bọc răng sứ',
     'Thử độ khít sát viền nướu, màu sắc thẩm mỹ, gắn cố định bằng cement nha khoa chuyên dụng và tinh chỉnh khớp cắn',
     'Hoàn tất phác đồ')
ON CONFLICT (phac_do_mau_id, buoc_so) DO UPDATE SET
    ten_giai_doan = EXCLUDED.ten_giai_doan,
    ten_dich_vu = EXCLUDED.ten_dich_vu,
    mo_ta = EXCLUDED.mo_ta,
    thoi_gian_nghi_giua_buoc = EXCLUDED.thoi_gian_nghi_giua_buoc;
