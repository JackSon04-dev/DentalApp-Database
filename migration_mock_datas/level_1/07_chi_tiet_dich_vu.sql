-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG CHI TIẾT DỊCH VỤ (Level 1)
-- 14 mức giá chi tiết cho 7 dịch vụ điều trị thông thường
-- Lưu ý: 3 dịch vụ bán sản phẩm (Niềng răng, Trồng răng Implant, Bọc răng sứ)
-- KHÔNG lưu trong bảng này, mà query trực tiếp danh mục từ bảng `san_pham` qua `dich_vu_id`.
-- Phụ thuộc: dich_vu
-- ============================================================================

INSERT INTO chi_tiet_dich_vu (dich_vu_id, ma_chi_tiet, ten_chi_tiet, gia, don_vi_tinh, trang_thai)
VALUES
    -- 1. Lấy cao răng (DV_CAORANG)
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_CAORANG'),
     'CTDV_CR_NHE', 'Lấy cao răng mức độ nhẹ (cao răng mỏng)', 300000, '2 hàm', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_CAORANG'),
     'CTDV_CR_TB', 'Lấy cao răng mức độ trung bình - nặng', 550000, '2 hàm', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_CAORANG'),
     'CTDV_CR_COMBO', 'Combo (lấy cao + đánh bóng + thổi cát + fluoride)', 800000, '2 hàm', 'hoat_dong'),

    -- 2. Trám răng (DV_TRAMRANG)
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TRAMRANG'),
     'CTDV_TR_NHO', 'Trám composite nhỏ - vừa', 600000, '1 răng', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TRAMRANG'),
     'CTDV_TR_LON', 'Trám thẩm mỹ lớn hoặc răng cửa', 1000000, '1 răng', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TRAMRANG'),
     'CTDV_TR_INLAY', 'Trám kỹ thuật cao / Inlay-Onlay sứ', 3500000, '1 răng', 'hoat_dong'),

    -- 3. Nhổ răng thường (DV_NHORANG)
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NHORANG'),
     'CTDV_NR_SUA', 'Nhổ răng sữa', 200000, '1 răng', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NHORANG'),
     'CTDV_NR_VINH', 'Nhổ răng vĩnh viễn bị lung lay', 700000, '1 răng', 'hoat_dong'),

    -- 4. Nhổ răng khôn (DV_RANGKHON)
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_RANGKHON'),
     'CTDV_RK_TREN', 'Răng khôn hàm trên dễ', 1500000, '1 răng', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_RANGKHON'),
     'CTDV_RK_DUOI', 'Răng khôn hàm dưới / tiểu phẫu khó', 3000000, '1 răng', 'hoat_dong'),

    -- 5. Khám tổng quát nha khoa (DV_KHAMTQ)
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_KHAMTQ'),
     'CTDV_KTQ_ALL', 'Khám + tư vấn + chụp phim toàn cảnh', 0, '1 lần khám', 'hoat_dong'),

    -- 6. Điều trị tủy răng (DV_TUYRANG)
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TUYRANG'),
     'CTDV_TUY_CUA', 'Điều trị tủy răng cửa / nanh', 2200000, '1 răng', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TUYRANG'),
     'CTDV_TUY_TIEN', 'Điều trị tủy răng tiền cối', 3200000, '1 răng', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TUYRANG'),
     'CTDV_TUY_COI', 'Điều trị tủy răng cối lớn', 4500000, '1 răng', 'hoat_dong'),

    -- 8. Tẩy trắng răng (DV_TAYTRANG)
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TAYTRANG'),
     'CTDV_TT_NHA', 'Tẩy trắng tại nhà (máng + thuốc)', 1500000, '2 hàm / 1 liệu trình', 'hoat_dong'),
    ((SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_TAYTRANG'),
     'CTDV_TT_PHONG', 'Tẩy trắng tại phòng khám (Laser/Plasma)', 2500000, '2 hàm / 1 liệu trình', 'hoat_dong')
ON CONFLICT (ma_chi_tiet) DO UPDATE SET
    ten_chi_tiet = EXCLUDED.ten_chi_tiet,
    gia = EXCLUDED.gia,
    don_vi_tinh = EXCLUDED.don_vi_tinh,
    trang_thai = EXCLUDED.trang_thai;
