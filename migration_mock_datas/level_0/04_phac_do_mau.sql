-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG PHÁC ĐỒ MẪU (Level 0)
-- 3 template chuẩn: Trồng răng Implant, Niềng răng, Bọc sứ
-- ============================================================================

INSERT INTO phac_do_mau (ma_phac_do_mau, ten_phac_do_mau, mo_ta, trang_thai)
VALUES
    ('PDM_IMPLANT', 'Phác đồ mẫu Cấy ghép Implant đơn lẻ',
     'Quy trình chuẩn y khoa cấy ghép 1 trụ Implant bao gồm khảo sát CT 3D, cấy trụ, cắt chỉ theo dõi và phục hình mão sứ.',
     'hoat_dong'),

    ('PDM_NIENGRANG', 'Phác đồ mẫu Chỉnh nha Niềng răng cố định 2 hàm',
     'Kế hoạch nắn chỉnh răng toàn diện 2 hàm kéo dài từ 12-24 tháng qua 4 giai đoạn gắn mắc cài, siết lực và đeo hàm duy trì.',
     'hoat_dong'),

    ('PDM_BOCSU', 'Phác đồ mẫu Phục hình Bọc răng sứ thẩm mỹ',
     'Quy trình mài cùi răng sinh học, lấy dấu kỹ thuật số và gắn cố định mão răng sứ trong 2 buổi hẹn.',
     'hoat_dong')
ON CONFLICT (ma_phac_do_mau) DO NOTHING;
