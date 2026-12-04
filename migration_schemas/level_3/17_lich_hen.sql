-- ============================================================================
-- 17. LỊCH HẸN (Tầng 3 - Giao dịch lịch hẹn)
-- Ghi nhận cuộc hẹn khám bệnh, liên kết bệnh nhân, ca trực và dịch vụ (15 cột)
-- Phụ thuộc: benh_nhan, ca_lam_viec, dich_vu, tai_khoan (nguoi_huy_id)
-- ============================================================================

DROP TABLE IF EXISTS lich_hen CASCADE;
CREATE TABLE lich_hen (
    id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_lich_hen          VARCHAR(30) UNIQUE,
    benh_nhan_id         UUID    NOT NULL,
    ca_lam_viec_id       UUID    NOT NULL,
    dich_vu_id           UUID    NOT NULL,
    ngay_hen             DATE    NOT NULL,
    gio_hen              TIME(6) NOT NULL,
    gio_ket_thuc_du_kien TIME(6) NOT NULL,
    trang_thai           VARCHAR(20) NOT NULL DEFAULT 'cho_xac_nhan',
    ly_do_huy            TEXT,
    nguoi_huy_id         UUID,
    ngay_huy             TIMESTAMPTZ(6),
    ghi_chu              TEXT,
    created_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_lich_hen_benh_nhan
        FOREIGN KEY (benh_nhan_id) REFERENCES benh_nhan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lich_hen_ca_lam_viec
        FOREIGN KEY (ca_lam_viec_id) REFERENCES ca_lam_viec(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lich_hen_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lich_hen_nguoi_huy
        FOREIGN KEY (nguoi_huy_id) REFERENCES tai_khoan(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);
