-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG LỊCH HẸN (Level 3)
-- Tạo lịch hẹn cho 4 ca bệnh nhân:
-- 1. BN002 (Lê Thị Bích): Bọc răng sứ (Đã hoàn thành xong 2/2 giai đoạn -> 2 lịch hẹn 'da_kham')
-- 2. BN003 (Trần Quốc Cường): Cấy ghép Implant (Đã xong 1 giai đoạn -> GĐ1: 'da_kham', GĐ2: 'da_xac_nhan')
-- 3. BN004 (Hoàng Phương Dung): Niềng răng mắc cài (Mới tạo, chưa xong giai đoạn nào -> GĐ1: 'da_xac_nhan')
-- 4. BN001 (Nguyễn Văn An): Khám chữa dịch vụ lẻ không phác đồ -> 'da_kham'
-- Phụ thuộc: benh_nhan, ca_lam_viec, dich_vu
-- ============================================================================

INSERT INTO lich_hen (
    ma_lich_hen, benh_nhan_id, ca_lam_viec_id, dich_vu_id,
    ngay_hen, gio_hen, gio_ket_thuc_du_kien, trang_thai, ghi_chu
)
VALUES
    -- ========================================================================
    -- 1. BN002 (Lê Thị Bích) - Phác đồ Bọc răng sứ (Hoàn tất 2 giai đoạn)
    -- ========================================================================
    -- Giai đoạn 1: Mài cùi răng, lấy dấu (02/10/2026 - Đã khám)
    (
        'LH_BOCSU_01',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN002'),
        (SELECT id FROM ca_lam_viec 
         WHERE nha_si_id = (SELECT id FROM nha_si WHERE ma_nha_si = 'NS002') 
           AND ngay = '2026-10-02' 
           AND gio_bat_dau = '08:00:00'),
        (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_BOCSU'),
        '2026-10-02', '08:30:00', '10:30:00', 'da_kham',
        'GĐ1 Bọc sứ: Mài cùi răng sinh học, lấy dấu 4 răng cửa hàm trên và gắn răng tạm bảo vệ.'
    ),

    -- Giai đoạn 2: Lắp mão toàn sứ Cercon HT hoàn thiện (06/10/2026 - Đã khám)
    (
        'LH_BOCSU_02',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN002'),
        (SELECT id FROM ca_lam_viec 
         WHERE nha_si_id = (SELECT id FROM nha_si WHERE ma_nha_si = 'NS002') 
           AND ngay = '2026-10-06' 
           AND gio_bat_dau = '13:30:00'),
        (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_BOCSU'),
        '2026-10-06', '14:00:00', '16:00:00', 'da_kham',
        'GĐ2 Bọc sứ: Thử sườn, gắn cố định 4 mão sứ Cercon HT và chỉnh khớp cắn hoàn tất phác đồ.'
    ),

    -- ========================================================================
    -- 2. BN003 (Trần Quốc Cường) - Phác đồ Implant (Đã xong GĐ1, GĐ2 chưa khám)
    -- ========================================================================
    -- Giai đoạn 1: Khảo sát CT 3D & Phẫu thuật cấy trụ (06/10/2026 - Đã khám)
    (
        'LH_IMPLANT_01',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN003'),
        (SELECT id FROM ca_lam_viec 
         WHERE nha_si_id = (SELECT id FROM nha_si WHERE ma_nha_si = 'NS001') 
           AND ngay = '2026-10-06' 
           AND gio_bat_dau = '08:00:00'),
        (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_IMPLANT'),
        '2026-10-06', '08:30:00', '11:00:00', 'da_kham',
        'GĐ1 Cấy ghép Implant: Khảo sát CT 3D & Phẫu thuật cấy trụ Implant Straumann Thụy Sĩ răng 36.'
    ),

    -- Giai đoạn 2: Tái khám cắt chỉ & kiểm tra lành thương (12/10/2026 - Đã xác nhận, chưa khám)
    (
        'LH_IMPLANT_02',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN003'),
        (SELECT id FROM ca_lam_viec 
         WHERE nha_si_id = (SELECT id FROM nha_si WHERE ma_nha_si = 'NS001') 
           AND ngay = '2026-10-12' 
           AND gio_bat_dau = '08:00:00'),
        (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_IMPLANT'),
        '2026-10-12', '09:00:00', '10:00:00', 'da_xac_nhan',
        'GĐ2 Cấy ghép Implant: Tái khám cắt chỉ và kiểm tra lành thương trụ Implant.'
    ),

    -- ========================================================================
    -- 3. BN004 (Hoàng Phương Dung) - Phác đồ Niềng răng (Mới tạo, chưa xong giai đoạn nào)
    -- ========================================================================
    -- Giai đoạn 1: Gắn mắc cài 2 hàm (10/10/2026 - Đã xác nhận, chưa khám)
    (
        'LH_NIENGRANG_01',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN004'),
        (SELECT id FROM ca_lam_viec 
         WHERE nha_si_id = (SELECT id FROM nha_si WHERE ma_nha_si = 'NS003') 
           AND ngay = '2026-10-10' 
           AND gio_bat_dau = '08:00:00'),
        (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_NIENGRANG'),
        '2026-10-10', '08:30:00', '11:00:00', 'da_xac_nhan',
        'GĐ1 Niềng răng: Khám khớp cắn, lấy dấu kỹ thuật số và gắn bộ mắc cài kim loại tự buộc 2 hàm.'
    ),

    -- ========================================================================
    -- 4. BN001 (Nguyễn Văn An) - Khám dịch vụ lẻ không theo phác đồ
    -- ========================================================================
    -- Khám tổng quát & Lấy cao răng (05/10/2026 - Đã khám)
    (
        'LH_KHAMLE_01',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN001'),
        (SELECT id FROM ca_lam_viec 
         WHERE nha_si_id = (SELECT id FROM nha_si WHERE ma_nha_si = 'NS004') 
           AND ngay = '2026-10-05' 
           AND gio_bat_dau = '08:00:00'),
        (SELECT id FROM dich_vu WHERE ma_dich_vu = 'DV_CAORANG'),
        '2026-10-05', '08:30:00', '10:00:00', 'da_kham',
        'Khám tổng quát, lấy cao răng mức độ nhẹ và trám răng composite.'
    )
ON CONFLICT (ma_lich_hen) DO UPDATE SET
    ca_lam_viec_id = EXCLUDED.ca_lam_viec_id,
    dich_vu_id = EXCLUDED.dich_vu_id,
    ngay_hen = EXCLUDED.ngay_hen,
    gio_hen = EXCLUDED.gio_hen,
    gio_ket_thuc_du_kien = EXCLUDED.gio_ket_thuc_du_kien,
    trang_thai = EXCLUDED.trang_thai,
    ghi_chu = EXCLUDED.ghi_chu;
