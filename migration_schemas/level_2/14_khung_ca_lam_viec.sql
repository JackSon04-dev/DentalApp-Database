-- ============================================================================
-- 14. KHUNG CA LÀM VIỆC (Tầng 2 - Lịch biểu và Kế hoạch điều trị dài hạn)
-- Ma trận phân ca trực mẫu lặp lại cố định theo các ngày trong tuần (9 cột)
-- Phụ thuộc: nha_si, phong_dieu_tri
-- ============================================================================

DROP TABLE IF EXISTS khung_ca_lam_viec CASCADE;
CREATE TABLE khung_ca_lam_viec (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    thu_trong_tuan    SMALLINT NOT NULL,
    gio_bat_dau       TIME(6)  NOT NULL,
    gio_ket_thuc      TIME(6)  NOT NULL,
    phong_dieu_tri_id UUID     NOT NULL,
    nha_si_id         UUID     NOT NULL,
    ghi_chu           VARCHAR(255),
    created_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_khung_ca_phong UNIQUE (thu_trong_tuan, gio_bat_dau, phong_dieu_tri_id),
    CONSTRAINT uq_khung_ca_nha_si UNIQUE (thu_trong_tuan, gio_bat_dau, nha_si_id),
    CONSTRAINT fk_khung_ca_nha_si
        FOREIGN KEY (nha_si_id) REFERENCES nha_si(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_khung_ca_phong
        FOREIGN KEY (phong_dieu_tri_id) REFERENCES phong_dieu_tri(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
