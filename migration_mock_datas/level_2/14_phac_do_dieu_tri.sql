-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG PHÁC ĐỒ ĐIỀU TRỊ (Level 2)
-- Tạo 3 phác đồ điều trị cho 3 bệnh nhân:
-- 1. BN003 (Trần Quốc Cường): Cấy ghép Implant - Trả trọn gói (tron_goi)
-- 2. BN004 (Hoàng Phương Dung): Niềng răng mắc cài - Trả từng giai đoạn (tung_giai_doan)
-- 3. BN002 (Lê Thị Bích): Bọc răng sứ thẩm mỹ - Trả từng giai đoạn (tung_giai_doan)
-- (BN001 khám lẻ dịch vụ thường nên không tạo phác đồ)
-- Phụ thuộc: benh_nhan, nha_si, phac_do_mau
-- ============================================================================

INSERT INTO phac_do_dieu_tri (
    ma_phac_do, benh_nhan_id, nha_si_id, phac_do_mau_id, ten_phac_do,
    chan_doan_ban_dau, hinh_thuc_thanh_toan, trang_thai,
    ngay_bat_dau, ngay_du_kien_hoan_thanh, ngay_hoan_thanh_thuc_te, ghi_chu
)
VALUES
    -- 1. Phác đồ Cấy ghép Implant (BN003 - Trả trọn gói)
    (
        'PDT_IMPLANT_001',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN003'),
        (SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'),
        (SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_IMPLANT'),
        'Phác đồ Cấy ghép Implant đơn lẻ răng 36',
        'Mất răng 36 do sâu răng vỡ lớn đã nhổ 6 tháng trước, tiêu xương ổ răng nhẹ. Chỉ định cấy ghép 01 trụ Implant Straumann Thụy Sĩ kết hợp phục hình mão toàn sứ Cercon.',
        'tron_goi',
        'dang_dieu_tri',
        '2026-10-06',
        '2026-11-15',
        NULL,
        'Bệnh nhân thanh toán 100% trọn gói ngay giai đoạn 1 để hưởng gói bảo hành trọn đời và ưu đãi giảm giá.'
    ),

    -- 2. Phác đồ Niềng răng mắc cài (BN004 - Trả từng giai đoạn)
    (
        'PDT_NIENGRANG_001',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN004'),
        (SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'),
        (SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_NIENGRANG'),
        'Phác đồ Chỉnh nha mắc cài kim loại tự buộc 2 hàm',
        'Sai khớp cắn hạng II, răng chen chúc cung hàm trên và lệch lạc nhẹ cung hàm dưới. Chỉ định niềng răng mắc cài kim loại tự buộc 2 hàm, theo dõi định kỳ 3 - 4 tuần/lần.',
        'tung_giai_doan',
        'dang_dieu_tri',
        '2026-10-07',
        '2027-10-07',
        NULL,
        'Bệnh nhân lựa chọn thanh toán trả theo 4 giai đoạn tiến độ điều trị.'
    ),

    -- 3. Phác đồ Bọc răng sứ thẩm mỹ (BN002 - Phác đồ hoàn thành ngắn nhất, bắt đầu 02/10 và kết thúc 06/10)
    (
        'PDT_BOCSU_001',
        (SELECT id FROM benh_nhan WHERE ma_benh_nhan = 'BN002'),
        (SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'),
        (SELECT id FROM phac_do_mau WHERE ma_phac_do_mau = 'PDM_BOCSU'),
        'Phác đồ Phục hình Bọc 4 răng sứ Cercon HT hàm trên',
        'Răng 11, 12, 21, 22 nhiễm màu tetracycline độ 3, mòn cổ răng, hình thể răng ngắn. Chỉ định mài cùi phục hình bọc 4 răng toàn sứ cao cấp Cercon HT.',
        'tung_giai_doan',
        'hoan_thanh',
        '2026-10-02',
        '2026-10-06',
        '2026-10-06',
        'Bệnh nhân đã hoàn thành cả 2 giai đoạn: Giai đoạn 1 mài cùi ngày 02/10 (tạm ứng 50%), Giai đoạn 2 lắp mão ngày 06/10 (thanh toán 50% còn lại).'
    )
ON CONFLICT (ma_phac_do) DO UPDATE SET
    ten_phac_do = EXCLUDED.ten_phac_do,
    chan_doan_ban_dau = EXCLUDED.chan_doan_ban_dau,
    hinh_thuc_thanh_toan = EXCLUDED.hinh_thuc_thanh_toan,
    trang_thai = EXCLUDED.trang_thai,
    ngay_bat_dau = EXCLUDED.ngay_bat_dau,
    ngay_du_kien_hoan_thanh = EXCLUDED.ngay_du_kien_hoan_thanh,
    ngay_hoan_thanh_thuc_te = EXCLUDED.ngay_hoan_thanh_thuc_te,
    ghi_chu = EXCLUDED.ghi_chu;
