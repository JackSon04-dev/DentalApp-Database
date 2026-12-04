-- ============================================================================
-- 12. NHẬT KÝ KIỂM TOÁN (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Ghi nhận lịch sử các biến động dữ liệu trên hệ thống phục vụ truy vết (8 cột)
-- Phụ thuộc: tai_khoan (tùy chọn)
-- ============================================================================

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nguoi_thuc_hien  UUID,
    bang_bi_thay_doi VARCHAR(100) NOT NULL,
    ban_ghi_id       UUID NOT NULL,
    hanh_dong        VARCHAR(20) NOT NULL,
    du_lieu_cu       JSONB,
    du_lieu_moi      JSONB,
    thoi_diem        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_audit_log_tai_khoan
        FOREIGN KEY (nguoi_thuc_hien) REFERENCES tai_khoan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
