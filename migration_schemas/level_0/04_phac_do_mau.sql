-- ============================================================================
-- 04. PHÁC ĐỒ MẪU (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Chứa các quy trình điều trị nha khoa chuẩn hóa để tái sử dụng (7 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS phac_do_mau CASCADE;
CREATE TABLE phac_do_mau (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_phac_do_mau  VARCHAR(30) UNIQUE,
    ten_phac_do_mau VARCHAR(200) NOT NULL,
    mo_ta           TEXT,
    trang_thai      VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at      TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);
