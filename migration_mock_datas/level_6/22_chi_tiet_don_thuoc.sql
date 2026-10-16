-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG CHI TIẾT ĐƠN THUỐC (Level 6)
-- Từng dòng thuốc chi tiết trong đơn thuốc do nha sĩ kê
-- 1. Đơn DT_IMPLANT_01 (4 thuốc): Augmentin 1g, Ibuprofen 400mg, Alpha Choay, Medoral
-- 2. Đơn DT_BOCSU_01 (2 thuốc): Efferalgan 500mg, Gel Kamistad-Gel N
-- 3. Đơn DT_KHAMLE_01 (2 thuốc): Panadol Extra, Dung dịch Kin Gingival
-- Phụ thuộc: don_thuoc
-- ============================================================================

INSERT INTO chi_tiet_don_thuoc (
    don_thuoc_id, ten_thuoc, hoat_chat, ham_luong, dang_bao_che,
    lieu_dung, so_luong, don_vi_tinh, so_lan_ngay, thoi_diem_uong,
    huong_dan, ghi_chu
)
VALUES
    -- ========================================================================
    -- 1. ĐƠN THUỐC HẬU PHẪU IMPLANT (DT_IMPLANT_01 - BN003)
    -- ========================================================================
    -- Kháng sinh: Augmentin 1g
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_IMPLANT_01'),
        'Augmentin 1g (GlaxoSmithKline)',
        'Amoxicillin + Acid clavulanic',
        '1000mg (875mg/125mg)',
        'Viên nén bao phim',
        '1 viên / lần',
        10,
        'Viên',
        2,
        'Sau khi ăn no (sáng 8h - tối 20h)',
        'Uống trọn viên thuốc với 1 cốc nước lớn ngay đầu bữa ăn. Uống đủ liều 5 ngày liên tục, không tự ý ngưng thuốc.',
        'Kháng sinh phổ rộng dự phòng nhiễm trùng vết mổ cấy ghép trụ Implant'
    ),

    -- Giảm đau, kháng viêm: Ibuprofen Stada 400mg
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_IMPLANT_01'),
        'Ibuprofen Stada 400mg',
        'Ibuprofen',
        '400mg',
        'Viên nén bao phim',
        '1 viên / lần',
        10,
        'Viên',
        2,
        'Sau khi ăn no (khi cảm thấy đau nhức)',
        'Uống sau bữa ăn no khi có cảm giác đau nhiều, mỗi lần cách nhau tối thiểu 6-8 tiếng. Không uống khi đói.',
        'Giảm đau nhức và chống phản ứng viêm sau phẫu thuật'
    ),

    -- Chống phù nề dạng men: Alpha Choay Sanofi
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_IMPLANT_01'),
        'Alpha Choay Sanofi',
        'Chymotrypsin',
        '4.2mg (21 microkatals)',
        'Viên ngậm dưới lưỡi',
        '2 viên / lần',
        20,
        'Viên',
        2,
        'Ngậm dưới lưỡi sau bữa ăn (sáng - chiều)',
        'Đặt 2 viên dưới lưỡi để thuốc tan tự nhiên từ từ, không nuốt trọn hay nhai vỡ viên để đạt hiệu quả chống phù nề mô tốt nhất.',
        'Kháng viêm dạng men chống sưng phù nề và tan máu bầm mô nướu'
    ),

    -- Nước súc miệng sát khuẩn: Medoral 250ml
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_IMPLANT_01'),
        'Nước súc miệng Medoral 250ml',
        'Chlorhexidine digluconate',
        '0.2%',
        'Dung dịch súc miệng',
        '15ml / lần',
        1,
        'Chai',
        3,
        'Sau khi chải răng sạch',
        'Dùng 15ml dung dịch súc nhẹ nhàng khoang miệng trong 30 giây rồi nhổ bỏ. Không nuốt, không súc lại bằng nước lọc và không ăn uống trong 30 phút sau khi súc.',
        'Sát khuẩn tại chỗ, bảo vệ lành thương huyệt ổ mổ Implant'
    ),

    -- ========================================================================
    -- 2. ĐƠN THUỐC BỌC RĂNG SỨ GĐ1 (DT_BOCSU_01 - BN002)
    -- ========================================================================
    -- Giảm đau, giảm ê buốt: Efferalgan 500mg
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_BOCSU_01'),
        'Efferalgan 500mg',
        'Paracetamol',
        '500mg',
        'Viên sủi bọt',
        '1 viên / lần',
        6,
        'Viên',
        2,
        'Hòa tan nước sau ăn khi thấy ê buốt cùi răng',
        'Hòa tan 1 viên trong 150ml nước đun sôi để nguội, uống khi hết bọt khí. Mỗi liều cách nhau 4-6 tiếng nếu còn cảm giác ê buốt cùi răng.',
        'Giảm ê buốt nhạy cảm ngà sau khi mài cùi răng sinh học'
    ),

    -- Gel làm dịu viền nướu: Kamistad-Gel N
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_BOCSU_01'),
        'Kamistad-Gel N (Stada)',
        'Lidocaine HCl + Chiết xuất hoa cúc Matricaria',
        '10g',
        'Gel bôi niêm mạc miệng',
        'Thoa lượng bằng hạt đậu quanh viền nướu',
        1,
        'Tuýp',
        3,
        'Sau khi vệ sinh răng miệng sạch',
        'Dùng tăm bông sạch lấy một lượng nhỏ thoa nhẹ quanh bờ viền nướu của 4 răng cửa đã mài và gắn răng tạm để làm dịu cảm giác cộm rát.',
        'Giảm kích ứng, chống viêm và gây tê bề mặt viền nướu'
    ),

    -- ========================================================================
    -- 3. ĐƠN THUỐC KHÁM LẺ (DT_KHAMLE_01 - BN001)
    -- ========================================================================
    -- Giảm đau nhẹ: Panadol Extra đỏ
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_KHAMLE_01'),
        'Panadol Extra đỏ (GSK)',
        'Paracetamol + Caffeine',
        '500mg / 65mg',
        'Viên nén bao phim',
        '1 viên / lần',
        4,
        'Viên',
        2,
        'Sau khi ăn no khi có cảm giác ê nhức',
        'Chỉ dùng khi có cảm giác ê buốt nhẹ sau khi trám răng 16 hoặc sau lấy cao răng. Uống cách nhau tối thiểu 6 giờ.',
        'Giảm cảm giác ê buốt nhẹ sau can thiệp trám phục hồi'
    ),

    -- Nước súc miệng săn se nướu: Kin Gingival 250ml
    (
        (SELECT id FROM don_thuoc WHERE ma_don_thuoc = 'DT_KHAMLE_01'),
        'Nước súc miệng Kin Gingival 250ml',
        'Chlorhexidine digluconate + Sodium Fluoride',
        '0.12% + 0.05%',
        'Dung dịch súc miệng',
        '10ml - 15ml / lần',
        1,
        'Chai',
        2,
        'Sáng và tối trước khi đi ngủ sau khi chải răng',
        'Ngậm dung dịch súc đều các kẽ răng trong 1 phút rồi nhổ ra. Không súc lại bằng nước lọc để hoạt chất bảo vệ cổ chân răng tối ưu.',
        'Kháng khuẩn, phòng ngừa viêm nướu và ngăn ngừa mảng bám tái hình thành'
    );
