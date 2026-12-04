-- ============================================================================
-- 24. CHI TIẾT HÓA ĐƠN (Tầng 5 - Chi tiết thực thi lâm sàng và Tiêu hao kho)
-- Từng khoản mục cấu thành trên hóa đơn viện phí: dịch vụ và vật tư (14 cột)
-- Phụ thuộc: hoa_don (CASCADE), dich_vu (SET NULL), san_pham (SET NULL)
-- ============================================================================

DROP TABLE IF EXISTS chi_tiet_hoa_don CASCADE;
CREATE TABLE chi_tiet_hoa_don (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    hoa_don_id  UUID NOT NULL,
    dich_vu_id  UUID,
    san_pham_id UUID,
    loai_muc    VARCHAR(20)  NOT NULL DEFAULT 'dich_vu',
    ten_muc     VARCHAR(255) NOT NULL,
    don_vi_tinh VARCHAR(50),
    so_luong    INTEGER NOT NULL DEFAULT 1,
    don_gia     DECIMAL(18, 2) NOT NULL DEFAULT 0,
    thanh_tien  DECIMAL(18, 2) NOT NULL DEFAULT 0,
    vi_tri_rang VARCHAR(50),
    ghi_chu     TEXT,
    created_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_cthd_hoa_don
        FOREIGN KEY (hoa_don_id) REFERENCES hoa_don(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cthd_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_cthd_san_pham
        FOREIGN KEY (san_pham_id) REFERENCES san_pham(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);
