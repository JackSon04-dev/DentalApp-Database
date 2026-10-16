-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG HÓA ĐƠN (Level 4)
-- Tạo 4 hóa đơn tương ứng cho 4 buổi khám đã hoàn thành:
-- 1. HD_KHAMLE_01: BN001 (05/10/2026) - Tiền mặt, áp voucher KM_CHAOMUNG giảm 10%
-- 2. HD_BOCSU_01: BN002 (02/10/2026) - Bọc sứ GĐ1: Chi phí 0 VNĐ (dịch vụ chuẩn bị đi kèm)
-- 3. HD_BOCSU_02: BN002 (06/10/2026) - Bọc sứ GĐ2: Chi phí 24.000.000 VNĐ (4 mão sứ Cercon HT), chuyển khoản
-- 4. HD_IMPLANT_01: BN003 (06/10/2026) - Implant GĐ1: Trả trọn gói trụ Straumann 38.000.000 VNĐ, áp KM_TRIAN giảm 1.000.000 VNĐ
-- Phụ thuộc: lich_hen, nhan_vien, phac_do_dieu_tri (optional), khuyen_mai (optional)
-- ============================================================================

INSERT INTO hoa_don (
    ma_hoa_don, lich_hen_id, phac_do_dieu_tri_id, nhan_vien_id,
    khuyen_mai_id, phuong_thuc_thanh_toan, trang_thai_thanh_toan,
    ngay_lap, ngay_thanh_toan, ghi_chu
)
VALUES
    -- 1. Hóa đơn khám lẻ BN001 (LH_KHAMLE_01)
    (
        'HD_KHAMLE_01',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_KHAMLE_01'),
        NULL,
        (SELECT id FROM nhan_vien WHERE ma_nhan_vien = 'NV001'),
        (SELECT id FROM khuyen_mai WHERE ma_khuyen_mai = 'KM_HE2026'),
        'tien_mat',
        'da_thanh_toan',
        '2026-10-05 10:00:00+07',
        '2026-10-05 10:05:00+07',
        'Thu phí khám tổng quát + lấy cao răng + trám composite. Áp voucher mùa hè giảm 10%.'
    ),

    -- 2. Hóa đơn Bọc sứ GĐ1 BN002 (LH_BOCSU_01) - 0 VNĐ (Thanh toán theo giai đoạn: phac_do_dieu_tri_id = NULL)
    (
        'HD_BOCSU_01',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_BOCSU_01'),
        NULL,
        (SELECT id FROM nhan_vien WHERE ma_nhan_vien = 'NV001'),
        NULL,
        'chuyen_khoan',
        'da_thanh_toan',
        '2026-10-02 10:30:00+07',
        '2026-10-02 10:35:00+07',
        'Giai đoạn 1 mài cùi lấy dấu và gắn răng tạm: Chi phí 0 VNĐ (dịch vụ đi kèm trọn gói bọc răng sứ).'
    ),

    -- 3. Hóa đơn Bọc sứ GĐ2 BN002 (LH_BOCSU_02) - 24.000.000 VNĐ (Thanh toán theo giai đoạn: phac_do_dieu_tri_id = NULL)
    (
        'HD_BOCSU_02',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_BOCSU_02'),
        NULL,
        (SELECT id FROM nhan_vien WHERE ma_nhan_vien = 'NV002'),
        NULL,
        'chuyen_khoan',
        'da_thanh_toan',
        '2026-10-06 16:00:00+07',
        '2026-10-06 16:05:00+07',
        'Giai đoạn 2 lắp 4 mão toàn sứ Cercon HT: 24.000.000 VNĐ (4 x 6.000.000đ), thanh toán chuyển khoản hoàn tất phác đồ.'
    ),

    -- 4. Hóa đơn Implant Trả trọn gói 1 lần BN003 (LH_IMPLANT_01) - Tổng toàn bộ 44.000.000 VNĐ
    (
        'HD_IMPLANT_01',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_IMPLANT_01'),
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_IMPLANT_001'),
        (SELECT id FROM nhan_vien WHERE ma_nhan_vien = 'NV001'),
        (SELECT id FROM khuyen_mai WHERE ma_khuyen_mai = 'KM_IMPLANT'),
        'chuyen_khoan',
        'da_thanh_toan',
        '2026-10-06 11:00:00+07',
        '2026-10-06 11:10:00+07',
        'Thanh toán trọn gói 1 lần toàn bộ phác đồ Implant răng 36 (Trụ Straumann SLA 38tr + Mão Cercon HT 6tr = 44.000.000 VNĐ). Áp voucher KM_IMPLANT giảm 2.000.000 VNĐ. Các buổi khám sau chỉ ghi nhận hồ sơ bệnh án và vật tư, không xuất hóa đơn.'
    )
ON CONFLICT (ma_hoa_don) DO UPDATE SET
    phuong_thuc_thanh_toan = EXCLUDED.phuong_thuc_thanh_toan,
    trang_thai_thanh_toan = EXCLUDED.trang_thai_thanh_toan,
    ngay_lap = EXCLUDED.ngay_lap,
    ngay_thanh_toan = EXCLUDED.ngay_thanh_toan,
    ghi_chu = EXCLUDED.ghi_chu;
