-- ============================================================================
-- 11. GIAI ĐOẠN PHÁC ĐỒ MẪU (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Chi tiết từng bước thực hiện tuần tự nằm trong phác đồ điều trị mẫu (9 cột)
-- Phụ thuộc: phac_do_mau
-- ============================================================================

DROP TABLE IF EXISTS giai_doan_phac_do_mau CASCADE;
CREATE TABLE giai_doan_phac_do_mau (
    id                       UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phac_do_mau_id           UUID NOT NULL,
    buoc_so                  INTEGER NOT NULL,
    ten_giai_doan            VARCHAR(200) NOT NULL,
    ten_dich_vu              VARCHAR(255),
    mo_ta                    TEXT,
    thoi_gian_nghi_giua_buoc VARCHAR(100),
    created_at               TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_buoc_so_giai_doan_mau UNIQUE (phac_do_mau_id, buoc_so),
    CONSTRAINT fk_gd_phac_do_mau_phac_do_mau
        FOREIGN KEY (phac_do_mau_id) REFERENCES phac_do_mau(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
