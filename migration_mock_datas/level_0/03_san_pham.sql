-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG SẢN PHẨM (Level 0)
-- Quản lý: Mão sứ, Cặp Implant+Abutment, Mắc cài, Dây cung, Khay niềng
-- Có trường dich_vu_id tương ứng
-- ============================================================================

INSERT INTO san_pham (ma_san_pham, ten_san_pham, loai, don_vi_tinh, gia_ban, so_luong_ton, muc_ton_toi_thieu, dich_vu_id, mo_ta, trang_thai)
VALUES
    -- 1. Nhóm Mão sứ (Dùng cho Bọc sứ hoặc lắp lên Trụ Implant - Chuẩn 3NF)
    ('SP_MAO_KL', 'Mão răng sứ kim loại Ni-Cr', 'vat_lieu_nha_khoa', 'Cái', 4000000, 25, 5,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_BOCSU'),
     'Mão răng sứ khung sườn hợp kim Ni-Cr phủ sứ bên ngoài, bảo hành 3 năm', 'hoat_dong'),

    ('SP_MAO_EMAX', 'Mão răng toàn sứ cao cấp Emax', 'vat_lieu_nha_khoa', 'Cái', 8500000, 30, 5,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_BOCSU'),
     'Mão toàn sứ thủy tinh IPS Emax độ trong mờ tự nhiên như răng thật, chịu lực 400MPa', 'hoat_dong'),

    ('SP_MAO_CERCON', 'Mão toàn sứ Cercon HT', 'vat_lieu_nha_khoa', 'Cái', 6000000, 30, 5,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_BOCSU'),
     'Mão toàn sứ Cercon HT Đức độ cứng 1200MPa, tương thích sinh học tuyệt đối', 'hoat_dong'),

    ('SP_VENEER_EMAX', 'Mặt dán sứ Veneer Emax Press', 'vat_lieu_nha_khoa', 'Cái', 8000000, 20, 3,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_BOCSU'),
     'Mặt dán sứ siêu mỏng 0.3 - 0.5mm bảo tồn tối đa răng thật, thẩm mỹ đỉnh cao', 'hoat_dong'),

    -- 2. Nhóm Cặp Trụ Implant + Abutment
    ('SP_IMP_KR', 'Cặp Trụ Implant + Abutment Hàn Quốc (Dentium)', 'vat_lieu_nha_khoa', 'Bộ', 15000000, 15, 3,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_IMPLANT'),
     'Trụ Implant Dentium Hàn Quốc ren xoắn kép tăng diện tích tiếp xúc xương', 'hoat_dong'),

    ('SP_IMP_US', 'Cặp Trụ Implant + Abutment Mỹ / Đức (Hiossen)', 'vat_lieu_nha_khoa', 'Bộ', 25000000, 10, 2,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_IMPLANT'),
     'Trụ Implant Hiossen ETIII công nghệ bề mặt SA xử lý tinh xảo', 'hoat_dong'),

    ('SP_IMP_CH', 'Cặp Trụ Implant + Abutment Thụy Sĩ (Straumann SLA)', 'vat_lieu_nha_khoa', 'Bộ', 38000000, 8, 2,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_IMPLANT'),
     'Trụ Implant Straumann SLA Thụy Sĩ dòng cao cấp nhất, thời gian tích hợp xương nhanh 3-4 tuần', 'hoat_dong'),

    -- 3. Nhóm Mắc cài & Niềng răng
    ('SP_MC_KL', 'Bộ mắc cài kim loại tiêu chuẩn MBT 0.022', 'dung_cu', 'Bộ', 4500000, 20, 5,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NIENGRANG'),
     'Bộ mắc cài kim loại cao cấp thép không gỉ 17-4, rãnh trượt 0.022', 'hoat_dong'),

    ('SP_MC_SU', 'Bộ mắc cài sứ tự buộc Damon Clear 2', 'dung_cu', 'Bộ', 9000000, 12, 3,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NIENGRANG'),
     'Mắc cài sứ trong suốt tự buộc công nghệ thụ động giảm ma sát, thẩm mỹ cao', 'hoat_dong'),

    ('SP_DAY_NITI', 'Cặp dây cung NiTi kích hoạt nhiệt', 'vat_tu', 'Cặp', 300000, 50, 10,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NIENGRANG'),
     'Dây cung Nickel Titanium biến đổi dẻo theo nhiệt độ miệng', 'hoat_dong'),

    ('SP_DAY_SS', 'Cặp dây cung thép không gỉ Stainless Steel', 'vat_tu', 'Cặp', 250000, 40, 10,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NIENGRANG'),
     'Dây cung thép chỉnh nha lực kéo ổn định đóng khoảng', 'hoat_dong'),

    ('SP_THUN_CH', 'Bộ thun chuỗi / thun buộc tại chỗ', 'vat_tu', 'Gói', 100000, 100, 20,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NIENGRANG'),
     'Thun buộc chỉnh nha đàn hồi y tế không độc hại', 'hoat_dong'),

    ('SP_KHAY_INVIS', 'Bộ khay niềng trong suốt Invisalign', 'vat_lieu_nha_khoa', 'Hộp', 45000000, 5, 1,
     (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NIENGRANG'),
     'Bộ khay niềng vật liệu SmartTrack chính hãng Align Technology', 'hoat_dong')
ON CONFLICT (ma_san_pham) DO NOTHING;
