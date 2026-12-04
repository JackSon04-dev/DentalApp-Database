-- ============================================================================
-- 15. CA LÀM VIỆC (Tầng 2 - Lịch biểu và Kế hoạch điều trị dài hạn)
-- Lịch trực thực tế từng ngày gắn với một bác sĩ tại một phòng xác định (10 cột)
-- Phụ thuộc: nha_si, phong_dieu_tri
-- ============================================================================

DROP TABLE IF EXISTS ca_lam_viec CASCADE;
CREATE TABLE ca_lam_viec (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nha_si_id         UUID    NOT NULL,
    phong_dieu_tri_id UUID    NOT NULL,
    ngay              DATE    NOT NULL,
    gio_bat_dau       TIME(6) NOT NULL,
    gio_ket_thuc      TIME(6) NOT NULL,
    trang_thai        VARCHAR(20) NOT NULL DEFAULT 'chua_dien_ra',
    ghi_chu           TEXT,
    created_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_ca_lam_viec_nha_si
        FOREIGN KEY (nha_si_id) REFERENCES nha_si(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ca_lam_viec_phong
        FOREIGN KEY (phong_dieu_tri_id) REFERENCES phong_dieu_tri(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
