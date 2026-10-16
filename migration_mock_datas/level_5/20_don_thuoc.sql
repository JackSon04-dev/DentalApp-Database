-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG ĐƠN THUỐC (Level 5)
-- Đơn thuốc ngoại trú do nha sĩ kê sau buổi khám/điều trị
-- 1. DT_KHAMLE_01: Cho BN001 (HSBA_KHAMLE_01) - BS. Phạm Thị Dung (NS004) kê
-- 2. DT_BOCSU_01: Cho BN002 (HSBA_BOCSU_01) - BS. Trần Thị Mai (NS002) kê
-- 3. DT_IMPLANT_01: Cho BN003 (HSBA_IMPLANT_01) - TS.BS. Nguyễn Văn Hùng (NS001) kê
-- Phụ thuộc: ho_so_benh_an, nha_si
-- ============================================================================

INSERT INTO don_thuoc (
    ma_don_thuoc, ho_so_id, nha_si_id, ngay_ke, so_ngay_dung,
    chan_doan, loi_dan, ghi_chu
)
VALUES
    -- 1. Đơn thuốc BN001 (Khám lẻ: Lấy cao răng & Trám răng 16)
    (
        'DT_KHAMLE_01',
        (SELECT id FROM ho_so_benh_an WHERE ma_ho_so = 'HSBA_KHAMLE_01'),
        (SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'),
        '2026-10-05',
        3,
        'Sau lấy cao răng 2 hàm và trám thẩm mỹ composite răng 16',
        'Uống thuốc giảm đau khi có cảm giác ê buốt nhẹ. Súc miệng đều đặn hàng ngày bằng dung dịch sát khuẩn sau khi đánh răng. Không nhai đồ cứng tại vị trí răng 16 trong 24h đầu.',
        'Đơn thuốc giảm đau, chống ê buốt và dung dịch súc miệng sát khuẩn ngừa mảng bám.'
    ),

    -- 2. Đơn thuốc BN002 (Bọc sứ GĐ1: Mài cùi 4 răng cửa & Răng tạm)
    (
        'DT_BOCSU_01',
        (SELECT id FROM ho_so_benh_an WHERE ma_ho_so = 'HSBA_BOCSU_01'),
        (SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'),
        '2026-10-02',
        3,
        'Sau mài cùi sinh học 4 răng cửa hàm trên (11, 12, 21, 22) và gắn răng tạm',
        'Uống thuốc giảm đau sau khi ăn no khi hết thuốc tê nếu cảm thấy ê buốt. Bôi gel thảo dược quanh viền nướu để làm dịu mô mềm. Tránh ăn đồ quá nóng hoặc quá lạnh.',
        'Đơn thuốc giảm đau nhạy cảm ngà răng và gel bôi săn se viền nướu.'
    ),

    -- 3. Đơn thuốc BN003 (Implant GĐ1: Phẫu thuật cấy trụ Straumann SLA răng 36)
    (
        'DT_IMPLANT_01',
        (SELECT id FROM ho_so_benh_an WHERE ma_ho_so = 'HSBA_IMPLANT_01'),
        (SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'),
        '2026-10-06',
        5,
        'Hậu phẫu cấy ghép trụ Implant Straumann SLA Thụy Sĩ vị trí răng 36',
        'Uống thuốc đúng giờ sau khi ăn no đủ 5 ngày liên tục, tuyệt đối không tự ý dừng kháng sinh. Cắn chặt gạc cầm máu, chườm lạnh ngoài má 24h đầu. Không khạc nhổ mạnh, không súc miệng mạnh trong ngày đầu. Tái khám cắt chỉ đúng hẹn ngày 12/10/2026.',
        'Đơn thuốc kháng sinh phổ rộng dự phòng nhiễm khuẩn, kháng viêm chống phù nề và giảm đau sau phẫu thuật cấy ghép trụ Implant.'
    )
ON CONFLICT (ma_don_thuoc) DO UPDATE SET
    ngay_ke = EXCLUDED.ngay_ke,
    so_ngay_dung = EXCLUDED.so_ngay_dung,
    chan_doan = EXCLUDED.chan_doan,
    loi_dan = EXCLUDED.loi_dan,
    ghi_chu = EXCLUDED.ghi_chu;
