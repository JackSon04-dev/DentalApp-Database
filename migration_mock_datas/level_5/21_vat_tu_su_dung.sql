-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG VẬT TƯ SỬ DỤNG (Level 5)
-- Ghi nhận vật tư/sản phẩm thực tế đã sử dụng trong buổi điều trị
-- Khớp chính xác với snapshot mo_ta_vat_tu_dich_vu của các giai đoạn phác đồ đã hoàn thành
-- 1. HSBA_BOCSU_02 (GĐ2 Phác đồ bọc răng sứ):
--    Snapshot: 'Mão toàn sứ Cercon HT-SP_MAO_CERCON'
--    -> SP_MAO_CERCON, số lượng 4 x 6.000.000 = 24.000.000 VNĐ
-- 2. HSBA_IMPLANT_01 (GĐ1 Phác đồ cấy ghép Implant):
--    Snapshot: 'Cặp Trụ Implant + Abutment Thụy Sĩ (Straumann SLA)-SP_IMP_CH'
--    -> SP_IMP_CH, số lượng 1 x 38.000.000 = 38.000.000 VNĐ
-- Phụ thuộc: ho_so_benh_an, san_pham
-- ============================================================================

INSERT INTO vat_tu_su_dung (
    ho_so_id, san_pham_id, so_luong, don_gia, ghi_chu
)
VALUES
    -- 1. Bọc răng sứ GĐ2 (BN002 - HSBA_BOCSU_02 - Ngày 06/10/2026)
    -- Lắp 4 mão toàn sứ Cercon HT khớp với snapshot 'Mão toàn sứ Cercon HT-SP_MAO_CERCON'
    (
        (SELECT id FROM ho_so_benh_an WHERE ma_ho_so = 'HSBA_BOCSU_02'),
        (SELECT id FROM san_pham WHERE ma_san_pham = 'SP_MAO_CERCON'),
        4,
        6000000,
        'Lắp cố định 4 mão toàn sứ Cercon HT răng 11, 12, 21, 22 (Khớp snapshot GĐ2: Mão toàn sứ Cercon HT-SP_MAO_CERCON)'
    ),

    -- 2. Implant GĐ1 (BN003 - HSBA_IMPLANT_01 - Ngày 06/10/2026)
    -- Cấy 01 trụ Straumann SLA khớp với snapshot 'Cặp Trụ Implant + Abutment Thụy Sĩ (Straumann SLA)-SP_IMP_CH'
    (
        (SELECT id FROM ho_so_benh_an WHERE ma_ho_so = 'HSBA_IMPLANT_01'),
        (SELECT id FROM san_pham WHERE ma_san_pham = 'SP_IMP_CH'),
        1,
        38000000,
        'Cấy ghép 01 trụ Implant Straumann SLA Thụy Sĩ vị trí răng 36 (Khớp snapshot GĐ1: Cặp Trụ Implant + Abutment Thụy Sĩ (Straumann SLA)-SP_IMP_CH)'
    );
