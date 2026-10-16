-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG KHUYẾN MÃI / VOUCHER (Level 0)
-- ============================================================================

INSERT INTO khuyen_mai (ma_khuyen_mai, ten_chuong_trinh, loai_giam, gia_tri_giam, ngay_bat_dau, ngay_ket_thuc, so_lan_su_dung_toi_da, so_lan_da_su_dung, trang_thai)
VALUES
    ('KM_HE2026', 'Chương trình Ưu Đãi Nụ Cười Mùa Hè 2026', 'phan_tram', 10.00,
     '2026-01-01', '2026-12-31', 100, 0, 'hoat_dong'),

    ('KM_IMPLANT', 'Trợ giá Cấy Ghép Răng Implant Chuyên Sâu', 'so_tien', 2000000.00,
     '2026-01-01', '2026-12-31', 50, 0, 'hoat_dong')
ON CONFLICT (ma_khuyen_mai) DO NOTHING;
