-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG DỊCH VỤ ĐIỀU TRỊ (Level 5)
-- Ghi nhận chi tiết dịch vụ thực tế đã thực hiện trong hồ sơ bệnh án
-- Quy tắc hệ thống:
-- 1. Các dịch vụ điều trị thông thường (Lấy cao răng, Trám răng, Nhổ răng,...) 
--    sẽ ghi nhận vào bảng này nối với chi_tiet_dich_vu.
-- 2. Ba dịch vụ bán sản phẩm (Bọc răng sứ, Cấy ghép Implant, Niềng răng) KHÔNG
--    lưu trong bảng này, mà khi thực hiện sẽ ghi nhận qua bảng vat_tu_su_dung (san_pham).
-- Phụ thuộc: ho_so_benh_an, chi_tiet_dich_vu
-- ============================================================================

INSERT INTO dich_vu_dieu_tri (
    ho_so_id, chi_tiet_dich_vu_id, so_luong, don_gia, vi_tri_rang, ghi_chu
)
VALUES
    -- 1. HSBA_KHAMLE_01 (BN001 - Khám lẻ ngày 05/10/2026):
    -- Dịch vụ 1: Lấy cao răng mức độ nhẹ (300.000 VNĐ)
    (
        (SELECT id FROM ho_so_benh_an WHERE ma_ho_so = 'HSBA_KHAMLE_01'),
        (SELECT id FROM chi_tiet_dich_vu WHERE ma_chi_tiet = 'CTDV_CR_NHE'),
        1,
        300000,
        '2 hàm',
        'Lấy cao răng siêu âm và đánh bóng men răng 2 hàm mức độ nhẹ'
    ),

    -- Dịch vụ 2: Trám composite nhỏ - vừa răng 16 (600.000 VNĐ)
    (
        (SELECT id FROM ho_so_benh_an WHERE ma_ho_so = 'HSBA_KHAMLE_01'),
        (SELECT id FROM chi_tiet_dich_vu WHERE ma_chi_tiet = 'CTDV_TR_NHO'),
        1,
        600000,
        'Răng 16',
        'Làm sạch xoang sâu men mặt nhai và trám thẩm mỹ composite 3M Z250'
    );
