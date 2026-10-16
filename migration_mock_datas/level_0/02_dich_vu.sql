-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG DỊCH VỤ (Level 0)
-- 10 dịch vụ chính với đầy đủ mô tả, quy trình và thời gian dự kiến
-- ============================================================================

INSERT INTO dich_vu (ma_dich_vu, ten_dich_vu, mo_ta, thong_tin_quy_trinh, thoi_gian_du_kien_phut, trang_thai)
VALUES
    ('DV_CAORANG', 'Lấy cao răng',
     'Loại bỏ cao răng, mảng bám và vi khuẩn dưới nướu. Phòng ngừa viêm nướu, viêm nha chu, hôi miệng và sâu răng. Đây là dịch vụ phòng ngừa cơ bản nhất.',
     'Sử dụng máy siêu âm kết hợp dụng cụ cầm tay làm sạch -> đánh bóng răng -> có thể bôi fluoride. Thời gian thực hiện khoảng 30-60 phút tùy mức độ cao răng.',
     45, 'hoat_dong'),

    ('DV_TRAMRANG', 'Trám răng',
     'Phục hồi răng bị sâu, mẻ hoặc khuyết bằng vật liệu composite hoặc GIC. Ngăn sâu lan rộng và bảo vệ tủy răng.',
     'Làm sạch lỗ sâu -> đặt vật liệu trám -> chiếu đèn quang trùng hợp cứng hóa. Trường hợp lỗ sâu lớn có thể sử dụng kỹ thuật Inlay/Onlay.',
     30, 'hoat_dong'),

    ('DV_NHORANG', 'Nhổ răng (răng sữa & thông thường)',
     'Loại bỏ răng sữa lung lay ở trẻ em, răng sâu nặng không thể cứu được hoặc răng lung lay do viêm nha chu.',
     'Gây tê tại chỗ -> nhổ bằng kẹp hoặc đòn bẩy chuyên dụng -> cầm máu. Trường hợp khó có thể cần cắt xương nhẹ.',
     30, 'hoat_dong'),

    ('DV_RANGKHON', 'Nhổ răng khôn',
     'Loại bỏ răng khôn mọc lệch, mọc ngầm, gây đau, viêm hoặc ảnh hưởng đến răng bên cạnh.',
     'Gây tê -> rạch nướu (nếu cần) -> cắt xương/chia thân răng -> lấy răng -> khâu đóng. Có thể kết hợp PRF hoặc ghép xương tùy trường hợp.',
     45, 'hoat_dong'),

    ('DV_KHAMTQ', 'Khám tổng quát nha khoa',
     'Phát hiện sớm sâu răng, viêm nướu, lệch khớp cắn và các vấn đề răng miệng khác. Kết hợp tư vấn vệ sinh và lập kế hoạch điều trị.',
     'Khám lâm sàng toàn diện + chụp phim nếu cần. Thời gian khoảng 15-30 phút.',
     20, 'hoat_dong'),

    ('DV_TUYRANG', 'Điều trị tủy răng',
     'Loại bỏ tủy bị viêm hoặc nhiễm trùng nhằm giữ lại răng thật thay vì phải nhổ bỏ.',
     'Mở buồng tủy -> làm sạch và tạo hình ống tủy -> trám bít ống tủy. Thường kết hợp bọc sứ sau khi điều trị xong.',
     60, 'hoat_dong'),

    ('DV_NIENGRANG', 'Niềng răng',
     'Chỉnh răng lệch lạc, hô, móm, thưa, khớp cắn sai để cải thiện thẩm mỹ và chức năng nhai.',
     'Gắn mắc cài hoặc mang khay Invisalign -> tái khám định kỳ 4-6 tuần trong thời gian 12-24 tháng.',
     60, 'hoat_dong'),

    ('DV_TAYTRANG', 'Tẩy trắng răng',
     'Làm sáng màu răng bị ố vàng do cà phê, thuốc lá, tuổi tác hoặc kháng sinh.',
     'Bôi gel tẩy trắng + chiếu đèn Laser/Plasma (tại phòng khám) hoặc mang máng tại nhà. Kết quả thường duy trì từ 6-18 tháng.',
     45, 'hoat_dong'),

    ('DV_IMPLANT', 'Trồng răng',
     'Thay thế răng đã mất bằng trụ titanium cắm vào xương hàm kết hợp mão sứ trên trụ. Phục hồi chức năng nhai gần như răng thật và ngăn tiêu xương hàm.',
     'Cấy trụ Implant -> chờ tích hợp xương 3-6 tháng -> gắn abutment + mão sứ. Có thể gắn răng tạm ngay sau khi cấy trụ.',
     60, 'hoat_dong'),

    ('DV_BOCSU', 'Bọc sứ',
     'Phục hình răng sâu lớn, gãy, đổi màu, thưa hoặc cải thiện thẩm mỹ nụ cười.',
     'Mài răng (đối với bọc sứ) hoặc mài rất ít (đối với Veneer) -> lấy dấu -> gắn mão sứ hoặc dán Veneer. Thường hoàn thành trong 2-3 buổi hẹn.',
     45, 'hoat_dong')
ON CONFLICT (ma_dich_vu) DO NOTHING;
