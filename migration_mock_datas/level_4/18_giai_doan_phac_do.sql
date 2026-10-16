-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG GIAI ĐOẠN PHÁC ĐỒ (Level 4)
-- Cá nhân hóa các giai đoạn từ phác đồ mẫu:
-- 1. PDT_BOCSU_001 (BN002): 2 giai đoạn (GĐ1: 0đ - hoàn thành; GĐ2: 24tr - hoàn thành)
-- 2. PDT_IMPLANT_001 (BN003): 3 giai đoạn (GĐ1: 38tr - hoàn thành; GĐ2: 0đ - chưa khám; GĐ3: 6tr - chưa khám)
-- 3. PDT_NIENGRANG_001 (BN004): 4 giai đoạn (GĐ1: 4.8tr - chưa khám; GĐ2, 3, 4: chưa khám)
-- Tuân thủ snapshot string format trong mo_ta_vat_tu_dich_vu
-- Phụ thuộc: phac_do_dieu_tri, lich_hen (optional)
-- ============================================================================

INSERT INTO giai_doan_phac_do (
    phac_do_id, buoc_so, ten_giai_doan, mo_ta, mo_ta_vat_tu_dich_vu,
    chi_phi, trang_thai_thanh_toan, lich_hen_id, trang_thai,
    ngay_du_kien, ngay_thuc_hien, co_phat_sinh, ghi_chu
)
VALUES
    -- ========================================================================
    -- 1. PHÁC ĐỒ BỌC RĂNG SỨ (PDT_BOCSU_001 - BN002) - 2 Giai đoạn
    -- ========================================================================
    -- Giai đoạn 1: Mài cùi răng sinh học & Lấy dấu (Chi phí 0 VNĐ)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_BOCSU_001'),
        1,
        'Mài cùi răng sinh học, lấy dấu & Gắn răng tạm',
        'Gây tê, mài cùi răng sinh học theo tỷ lệ an toàn, lấy dấu cao su chính xác và gắn răng tạm bảo vệ',
        'Mài cùi răng sinh học lấy dấu, Răng tạm bảo vệ',
        0,
        'da_thanh_toan',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_BOCSU_01'),
        'da_hoan_thanh',
        '2026-10-02', '2026-10-02', FALSE,
        'Giai đoạn chuẩn bị, chi phí kỹ thuật đi kèm trọn gói bọc răng sứ.'
    ),

    -- Giai đoạn 2: Lắp 4 mão sứ Cercon HT (Chi phí 24.000.000 VNĐ)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_BOCSU_001'),
        2,
        'Thử sườn, gắn cố định mão răng sứ & Chỉnh khớp cắn',
        'Thử độ khít sát viền nướu, màu sắc thẩm mỹ, gắn cố định bằng cement nha khoa chuyên dụng và tinh chỉnh khớp cắn',
        'Mão toàn sứ Cercon HT-SP_MAO_CERCON',
        24000000,
        'da_thanh_toan',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_BOCSU_02'),
        'da_hoan_thanh',
        '2026-10-06', '2026-10-06', FALSE,
        'Lắp 4 mão toàn sứ Cercon HT (4 x 6.000.000đ = 24.000.000đ), thanh toán hoàn tất toàn bộ phác đồ.'
    ),

    -- ========================================================================
    -- 2. PHÁC ĐỒ CẤY GHÉP IMPLANT (PDT_IMPLANT_001 - BN003) - 3 Giai đoạn
    -- ========================================================================
    -- Giai đoạn 1: Cấy trụ Straumann SLA Thụy Sĩ (Chi phí trọn gói 38.000.000 VNĐ)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_IMPLANT_001'),
        1,
        'Khảo sát CT 3D & Phẫu thuật cấy trụ Implant',
        'Chụp phim CT ConeBeam 3D, lập kế hoạch định vị máng hướng dẫn và cấy ghép trụ titanium vào xương hàm',
        'Cặp Trụ Implant + Abutment Thụy Sĩ (Straumann SLA)-SP_IMP_CH',
        38000000,
        'da_thanh_toan',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_IMPLANT_01'),
        'da_hoan_thanh',
        '2026-10-06', '2026-10-06', FALSE,
        'Bệnh nhân thanh toán 100% trọn gói trụ Straumann SLA ngay đợt 1.'
    ),

    -- Giai đoạn 2: Tái khám cắt chỉ (Chi phí 0 VNĐ - Đã bao gồm trong trọn gói)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_IMPLANT_001'),
        2,
        'Tái khám cắt chỉ & Chờ tích hợp xương hàm',
        'Kiểm tra vết thương, cắt chỉ phẫu thuật và theo dõi quá trình lành thương, tích hợp xương',
        'Tái khám cắt chỉ và theo dõi tích hợp xương',
        0,
        'da_thanh_toan',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_IMPLANT_02'),
        'chua_thuc_hien',
        '2026-10-12', NULL, FALSE,
        'Tái khám cắt chỉ phẫu thuật theo lịch hẹn ngày 12/10/2026.'
    ),

    -- Giai đoạn 3: Phục hình mão toàn sứ Cercon HT lên Implant (6.000.000 VNĐ - Đã thanh toán trọn gói)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_IMPLANT_001'),
        3,
        'Lấy dấu, gắn Abutment & Lắp mão sứ hoàn thiện',
        'Mở nắp lành thương, gắn khớp nối Abutment, lấy dấu phục hình và gắn cố định mão răng sứ lên trụ',
        'Mão toàn sứ Cercon HT-SP_MAO_CERCON',
        6000000,
        'da_thanh_toan',
        NULL,
        'chua_thuc_hien',
        '2026-11-15', NULL, FALSE,
        'Chuẩn hóa 3NF: Mão toàn sứ lắp trên trụ Implant đã được tính tổng và thanh toán trọn gói 1 lần từ buổi đầu.'
    ),

    -- ========================================================================
    -- 3. PHÁC ĐỒ NIỀNG RĂNG MẮC CÀI (PDT_NIENGRANG_001 - BN004) - 4 Giai đoạn
    -- ========================================================================
    -- Giai đoạn 1: Gắn mắc cài 2 hàm (4.800.000 VNĐ)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_NIENGRANG_001'),
        1,
        'Khám khớp cắn, lấy dấu & Gắn mắc cài 2 hàm',
        'Khám lâm sàng, chụp phim Cephalo/Panorama, lấy dấu mẫu hàm kỹ thuật số và gắn bộ mắc cài 2 hàm',
        'Bộ mắc cài kim loại tiêu chuẩn MBT 0.022-SP_MC_KL, Cặp dây cung NiTi kích hoạt nhiệt-SP_DAY_NITI',
        4800000,
        'chua_thanh_toan',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_NIENGRANG_01'),
        'chua_thuc_hien',
        '2026-10-10', NULL, FALSE,
        'Đợt 1 gắn mắc cài kim loại và dây cung NiTi kích hoạt nhiệt.'
    ),

    -- Giai đoạn 2: Thay thun & Tinh chỉnh đợt 1 (400.000 VNĐ)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_NIENGRANG_001'),
        2,
        'Tinh chỉnh khớp cắn & Thay thun / Dây cung đợt 1',
        'Kiểm tra độ di chuyển răng, thay dây cung NiTi kích hoạt nhiệt và thay thun chuỗi đóng khoảng',
        'Bộ thun chuỗi / thun buộc tại chỗ-SP_THUN_CH, Cặp dây cung NiTi kích hoạt nhiệt-SP_DAY_NITI',
        400000,
        'chua_thanh_toan',
        NULL,
        'chua_thuc_hien',
        '2026-11-10', NULL, FALSE,
        'Tái khám sau 4 tuần thay thun và dây cung kéo lực.'
    ),

    -- Giai đoạn 3: Siết lực đóng khoảng đợt 2 (350.000 VNĐ)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_NIENGRANG_001'),
        3,
        'Siết lực đóng khoảng & Tinh chỉnh trục răng đợt 2',
        'Thay dây cung thép Stainless Steel, kích hoạt lò xo kéo đóng khoảng nhổ răng và chỉnh trục thân răng',
        'Cặp dây cung thép không gỉ Stainless Steel-SP_DAY_SS, Bộ thun chuỗi / thun buộc tại chỗ-SP_THUN_CH',
        350000,
        'chua_thanh_toan',
        NULL,
        'chua_thuc_hien',
        '2026-12-10', NULL, FALSE,
        'Thay dây cung thép đóng khoảng nhổ răng.'
    ),

    -- Giai đoạn 4: Tháo mắc cài & Bàn giao hàm duy trì (0 VNĐ)
    (
        (SELECT id FROM phac_do_dieu_tri WHERE ma_phac_do = 'PDT_NIENGRANG_001'),
        4,
        'Tháo mắc cài, vệ sinh & Bàn giao hàm duy trì',
        'Tháo gỡ toàn bộ hệ thống mắc cài, đánh bóng bề mặt men răng và bàn giao máng duy trì chống tái phát',
        'Tháo mắc cài đánh bóng men răng, Bàn giao máng duy trì',
        0,
        'chua_thanh_toan',
        NULL,
        'chua_thuc_hien',
        '2027-04-10', NULL, FALSE,
        'Hoàn tất quá trình chỉnh nha, bàn giao máng duy trì chống xô lệch.'
    )
ON CONFLICT (phac_do_id, buoc_so) DO UPDATE SET
    ten_giai_doan = EXCLUDED.ten_giai_doan,
    mo_ta = EXCLUDED.mo_ta,
    mo_ta_vat_tu_dich_vu = EXCLUDED.mo_ta_vat_tu_dich_vu,
    chi_phi = EXCLUDED.chi_phi,
    trang_thai_thanh_toan = EXCLUDED.trang_thai_thanh_toan,
    lich_hen_id = EXCLUDED.lich_hen_id,
    trang_thai = EXCLUDED.trang_thai,
    ngay_du_kien = EXCLUDED.ngay_du_kien,
    ngay_thuc_hien = EXCLUDED.ngay_thuc_hien,
    ghi_chu = EXCLUDED.ghi_chu;
