-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG HỒ SƠ BỆNH ÁN (Level 4)
-- Tạo hồ sơ bệnh án cho 4 buổi khám đã hoàn thành (trang_thai = 'da_kham'):
-- 1. HSBA_KHAMLE_01: BN001 (05/10/2026) - Khám tổng quát, lấy cao răng, trám composite
-- 2. HSBA_BOCSU_01: BN002 (02/10/2026) - Bọc sứ GĐ1: Mài cùi răng, lấy dấu, gắn răng tạm
-- 3. HSBA_BOCSU_02: BN002 (06/10/2026) - Bọc sứ GĐ2: Lắp 4 mão sứ Cercon HT hoàn thiện
-- 4. HSBA_IMPLANT_01: BN003 (06/10/2026) - Implant GĐ1: Phẫu thuật cấy trụ Straumann SLA Thụy Sĩ răng 36
-- Phụ thuộc: lich_hen (1:1 qua lich_hen_id)
-- ============================================================================

INSERT INTO ho_so_benh_an (
    ma_ho_so, lich_hen_id, chan_doan, phuong_phap_dieu_tri,
    ket_qua, loi_dan, ngay_kham, ngay_tai_kham, tinh_trang_rang_mieng, ghi_chu
)
VALUES
    -- 1. BN001: Khám tổng quát & Lấy cao răng (LH_KHAMLE_01)
    (
        'HSBA_KHAMLE_01',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_KHAMLE_01'),
        'Vôi răng bám mảng bám độ 1, sâu men răng 16 (xoang I nhỏ)',
        'Lấy cao răng siêu âm 2 hàm, đánh bóng men răng, làm sạch xoang sâu và trám phục hồi composite 3M Z250',
        'Sạch mảng bám vôi răng, mối trám thẩm mỹ khít sát, không cộm cắn',
        'Tránh nhai đồ quá cứng trong 24h đầu, chải răng đúng cách ngày 2 lần, tái khám sau 6 tháng',
        '2026-10-05', '2027-04-05',
        'Nướu hồng hào, không chảy máu, vệ sinh răng miệng mức độ khá',
        'Bệnh nhân tuân thủ tốt, đã kê đơn dặn dò vệ sinh kỹ lưỡng'
    ),

    -- 2. BN002: Bọc sứ Giai đoạn 1 (LH_BOCSU_01)
    (
        'HSBA_BOCSU_01',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_BOCSU_01'),
        'Răng 11, 12, 21, 22 nhiễm màu tetracycline độ 3, hình thể răng ngắn, mòn men cổ răng',
        'Gây tê cục bộ, mài cùi sinh học bảo tồn tủy 4 răng cửa trên, lấy dấu cao su chính xác chuyển Labo và gắn răng tạm bảo vệ',
        'Cùi răng mài đúng trục giải phẫu, bờ vai khít sát, tủy răng an toàn, răng tạm lưu giữ tốt',
        'Ăn đồ mềm, không cắn xé đồ cứng bằng răng tạm, súc miệng nước muối ấm, hẹn 4 ngày sau lắp răng sứ',
        '2026-10-02', '2026-10-06',
        'Răng tạm ổn định, nướu viền lành thương tốt',
        'Labo cam kết giao 4 mão Cercon HT chuẩn màu A1 vào sáng ngày 06/10'
    ),

    -- 3. BN002: Bọc sứ Giai đoạn 2 (LH_BOCSU_02)
    (
        'HSBA_BOCSU_02',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_BOCSU_02'),
        'Hậu phục hình mài cùi 4 răng cửa hàm trên, khớp cắn ổn định',
        'Tháo răng tạm, vệ sinh cùi răng, thử sườn 4 mão sứ Cercon HT, kiểm tra tiếp xúc điểm và gắn cố định bằng cement RelyX Luting 2, tinh chỉnh khớp cắn',
        'Mão sứ Cercon HT màu sắc tự nhiên A1, khít sát đường hoàn tất, khớp cắn chuẩn, bệnh nhân rất hài lòng',
        'Ăn nhai nhẹ nhàng trong ngày đầu, sử dụng chỉ nha khoa vệ sinh kẽ răng, bảo hành răng sứ 10 năm',
        '2026-10-06', '2027-04-06',
        'Thẩm mỹ hoàn hảo, nướu ôm sát viền mão sứ, không cộm cắn',
        'Hoàn tất toàn bộ phác đồ bọc 4 răng sứ Cercon HT, bàn giao thẻ bảo hành chính hãng'
    ),

    -- 4. BN003: Implant Giai đoạn 1 (LH_IMPLANT_01)
    (
        'HSBA_IMPLANT_01',
        (SELECT id FROM lich_hen WHERE ma_lich_hen = 'LH_IMPLANT_01'),
        'Mất răng 36, tiêu xương ổ răng nhẹ, mật độ xương D2 thích hợp cấy ghép Implant',
        'Gây tê tại chỗ, rạch vạt bộc lộ xương, khoan xương theo trình tự tiêu chuẩn và cấy ghép 01 trụ Implant Straumann SLA Thụy Sĩ (đường kính 4.1mm, dài 10mm), vặn nắp lành thương healing cap và khâu đóng vết mổ',
        'Trụ Implant đạt lực siết sơ khởi (ISQ 75, torque 35 Ncm), vị trí lý tưởng, vết mổ khâu kín',
        'Cắn chặt gạc 45 phút, chườm lạnh ngoài má 24h đầu, uống thuốc theo toa, ăn đồ mềm nguội, không súc miệng mạnh, tái khám cắt chỉ sau 7 ngày',
        '2026-10-06', '2026-10-12',
        'Huyệt ổ răng 36 lành thương ban đầu tốt, không chảy máu thêm',
        'Phẫu thuật thành công mỹ mãn, hẹn cắt chỉ ngày 12/10/2026'
    )
ON CONFLICT (ma_ho_so) DO UPDATE SET
    chan_doan = EXCLUDED.chan_doan,
    phuong_phap_dieu_tri = EXCLUDED.phuong_phap_dieu_tri,
    ket_qua = EXCLUDED.ket_qua,
    loi_dan = EXCLUDED.loi_dan,
    ngay_kham = EXCLUDED.ngay_kham,
    ngay_tai_kham = EXCLUDED.ngay_tai_kham,
    tinh_trang_rang_mieng = EXCLUDED.tinh_trang_rang_mieng,
    ghi_chu = EXCLUDED.ghi_chu;
