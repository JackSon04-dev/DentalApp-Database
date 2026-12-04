-- ============================================================================
-- 20. GIAI ĐOẠN PHÁC ĐỒ (Tầng 4 - Bệnh án lâm sàng và Hạch toán viện phí)
-- Các bước điều trị thực tế được triển khai theo tiến độ của bệnh nhân (14 cột)
-- Phụ thuộc: phac_do_dieu_tri, lich_hen (0..1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS giai_doan_phac_do CASCADE;
CREATE TABLE giai_doan_phac_do (
    id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phac_do_id           UUID NOT NULL,
    buoc_so              INTEGER NOT NULL,
    ten_giai_doan        VARCHAR(200) NOT NULL,
    mo_ta                TEXT,
    mo_ta_vat_tu_dich_vu TEXT,
    lich_hen_id          UUID UNIQUE,
    trang_thai           VARCHAR(20) NOT NULL DEFAULT 'chua_thuc_hien',
    ngay_du_kien         DATE,
    ngay_thuc_hien       DATE,
    co_phat_sinh         BOOLEAN NOT NULL DEFAULT FALSE,
    ghi_chu              TEXT,
    created_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_buoc_so_giai_doan UNIQUE (phac_do_id, buoc_so),
    CONSTRAINT fk_gd_phac_do_phac_do
        FOREIGN KEY (phac_do_id) REFERENCES phac_do_dieu_tri(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_gd_phac_do_lich_hen
        FOREIGN KEY (lich_hen_id) REFERENCES lich_hen(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
