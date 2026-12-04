-- ============================================================================
-- 3 TRÌNH KÍCH HOẠT GHI VẾT KIỂM TOÁN (AUDIT TRIGGERS) - Mục 4.3.6.1 (Bảng 4.23)
-- Yêu cầu hàm fn_audit_ghi_vet() đã được tạo (xem function/fn_audit_ghi_vet.sql)
-- Gắn trên 3 bảng nhạy cảm: ho_so_benh_an, hoa_don, bang_luong
-- ============================================================================

CREATE OR REPLACE TRIGGER trg_ho_so_benh_an_audit
    AFTER UPDATE OR DELETE ON ho_so_benh_an
    FOR EACH ROW EXECUTE FUNCTION fn_audit_ghi_vet();

CREATE OR REPLACE TRIGGER trg_hoa_don_audit
    AFTER UPDATE OR DELETE ON hoa_don
    FOR EACH ROW EXECUTE FUNCTION fn_audit_ghi_vet();

CREATE OR REPLACE TRIGGER trg_bang_luong_audit
    AFTER UPDATE OR DELETE ON bang_luong
    FOR EACH ROW EXECUTE FUNCTION fn_audit_ghi_vet();
