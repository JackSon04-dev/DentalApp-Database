-- ============================================================================
-- 21. DỊCH VỤ ĐIỀU TRỊ (Tầng 5 - Chi tiết thực thi lâm sàng và Tiêu hao kho)
-- Chi tiết các thủ thuật y khoa đã thực hiện trên từng vị trí răng (9 cột)
-- Phụ thuộc: ho_so_benh_an, dich_vu
-- ============================================================================

DROP TABLE IF EXISTS dich_vu_dieu_tri CASCADE;
CREATE TABLE dich_vu_dieu_tri (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ho_so_id    UUID    NOT NULL,
    dich_vu_id  UUID    NOT NULL,
    so_luong    INTEGER NOT NULL DEFAULT 1,
    don_gia     DECIMAL(18, 2) NOT NULL,
    vi_tri_rang VARCHAR(50),
    ghi_chu     TEXT,
    created_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_dvdt_ho_so
        FOREIGN KEY (ho_so_id) REFERENCES ho_so_benh_an(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_dvdt_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
