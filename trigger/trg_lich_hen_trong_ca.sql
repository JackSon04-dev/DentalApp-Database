-- ============================================================================
-- TRÌNH KÍCH HOẠT KIỂM TRA LỊCH HẸN NẰM TRONG CA - Mục 4.3.2.3
-- Yêu cầu hàm fn_lich_hen_trong_ca() đã được tạo (xem function/fn_lich_hen_trong_ca.sql)
-- ============================================================================

CREATE OR REPLACE TRIGGER trg_lich_hen_trong_ca
    BEFORE INSERT OR UPDATE OF ca_lam_viec_id, ngay_hen, gio_hen, gio_ket_thuc_du_kien
    ON lich_hen
    FOR EACH ROW EXECUTE FUNCTION fn_lich_hen_trong_ca();
