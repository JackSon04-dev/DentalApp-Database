-- ============================================================================
-- 07. SẢN PHẨM (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Quản lý danh mục vật tư tiêu hao, dụng cụ nha khoa và tồn kho (13 cột)
-- Phụ thuộc: dich_vu (tùy chọn)
-- ============================================================================

DROP TABLE IF EXISTS san_pham CASCADE;
CREATE TABLE san_pham (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_san_pham       VARCHAR(30) UNIQUE,
    ten_san_pham      VARCHAR(200) NOT NULL,
    loai              VARCHAR(50)  NOT NULL,
    don_vi_tinh       VARCHAR(50)  NOT NULL,
    gia_ban           DECIMAL(18, 2) NOT NULL DEFAULT 0,
    so_luong_ton      INTEGER NOT NULL DEFAULT 0,
    muc_ton_toi_thieu INTEGER NOT NULL DEFAULT 0,
    dich_vu_id        UUID,
    mo_ta             TEXT,
    trang_thai        VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_san_pham_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);
