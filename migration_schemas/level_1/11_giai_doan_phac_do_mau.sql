-- ============================================================================
-- 11. GIAI ĐOẠN PHÁC ĐỒ MẪU (Level 1)
-- Luồng phụ: Các bước giai đoạn trong template phác đồ mẫu
-- Phụ thuộc: phac_do_mau
-- ============================================================================

DROP TABLE IF EXISTS giai_doan_phac_do_mau CASCADE;
CREATE TABLE giai_doan_phac_do_mau (
    id                       UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phac_do_mau_id           UUID NOT NULL
                             REFERENCES phac_do_mau(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    buoc_so                  INTEGER NOT NULL,
    ten_giai_doan            VARCHAR(200) NOT NULL,
    ten_dich_vu              VARCHAR(255),
    mo_ta                    TEXT,
    thoi_gian_nghi_giua_buoc VARCHAR(100),
    created_at               TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    -- Chống trùng số bước trong cùng phác đồ mẫu
    CONSTRAINT uq_buoc_so_giai_doan_mau UNIQUE (phac_do_mau_id, buoc_so)
);

CREATE TRIGGER trg_giai_doan_phac_do_mau_updated_at
    BEFORE UPDATE ON giai_doan_phac_do_mau
    FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
