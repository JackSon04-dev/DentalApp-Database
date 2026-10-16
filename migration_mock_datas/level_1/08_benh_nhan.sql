-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG BỆNH NHÂN (Level 1)
-- 4 bệnh nhân cụ thể cho 4 kịch bản điều trị
-- Phụ thuộc: tai_khoan
-- ============================================================================

INSERT INTO benh_nhan (tai_khoan_id, ma_benh_nhan, ho_ten, ngay_sinh, gioi_tinh, sdt, email, dia_chi, hinh_anh_url, tien_su_benh, di_ung, ghi_chu)
VALUES
    -- BN 1 (Kịch bản 1: Khám thường - Lấy cao răng + Trám răng composite)
    ((SELECT id FROM tai_khoan WHERE username = 'bn_nguyenan'),
     'BN001', 'Nguyễn Văn An', '1993-05-14', 'nam', '0901112233', 'nguyenvanan93@gmail.com',
     '123 Cầu Giấy, Phường Dịch Vọng, Quận Cầu Giấy, Hà Nội', NULL,
     'Không có tiền sử bệnh tim mạch hay huyết áp', 'Không có dị ứng thuốc đã biết',
     'Bệnh nhân chăm sóc răng miệng đều đặn, đến khám định kỳ vệ sinh và trám kẽ răng sâu'),

    -- BN 2 (Kịch bản 2: Khám thường - Nhổ răng khôn khó + Đơn thuốc + Voucher)
    ((SELECT id FROM tai_khoan WHERE username = 'bn_lethibich'),
     'BN002', 'Lê Thị Bích', '2000-08-20', 'nu', '0902223344', 'bichle2000@gmail.com',
     '45 Nguyễn Trãi, Phường Thượng Đình, Quận Thanh Xuân, Hà Nội', NULL,
     'Đau nhức sưng viêm nướu góc hàm dưới bên trái nhiều đợt', 'Dị ứng nhẹ với thuốc giảm đau Aspirin',
     'Răng số 38 mọc lệch 90 độ đâm vào răng 37, cần tiểu phẫu nhổ sớm'),

    -- BN 3 (Kịch bản 3: Phác đồ Trồng răng Implant Thụy Sĩ - Trả 1 lần trọn gói)
    ((SELECT id FROM tai_khoan WHERE username = 'bn_trancuong'),
     'BN003', 'Trần Quốc Cường', '1970-11-03', 'nam', '0903334455', 'cuongtran1970@gmail.com',
     '78 Trần Duy Hưng, Phường Trung Hòa, Quận Cầu Giấy, Hà Nội', NULL,
     'Mất răng cối 46 lâu năm dẫn đến tiêu xương nhẹ, có tiền sử tăng huyết áp nhẹ đã kiểm soát ổn định', 'Không dị ứng',
     'Mong muốn cấy ghép trụ Implant Thụy Sĩ chất lượng cao nhất, thanh toán trọn gói 1 lần'),

    -- BN 4 (Kịch bản 4: Phác đồ Niềng răng mắc cài kim loại - Trả theo từng đợt)
    ((SELECT id FROM tai_khoan WHERE username = 'bn_hoangdung'),
     'BN004', 'Hoàng Phương Dung', '2004-03-25', 'nu', '0904445566', 'dungphuong2004@gmail.com',
     '12 Chùa Bộc, Phường Quang Trung, Quận Đống Đa, Hà Nội', NULL,
     'Khớp cắn sâu hạng II, răng khấp khểnh hàm trên', 'Không có dị ứng thuốc',
     'Sinh viên đại học, chọn phương án thanh toán theo từng giai đoạn điều trị')
ON CONFLICT (ma_benh_nhan) DO NOTHING;
