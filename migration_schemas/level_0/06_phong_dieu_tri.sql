-- ============================================================================
-- 06. PHÒNG ĐIỀU TRỊ (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Danh mục các phòng điều trị của phòng khám (7 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS phong_dieu_tri CASCADE;
CREATE TABLE phong_dieu_tri (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_phong   VARCHAR(20) UNIQUE,
    ten_phong  VARCHAR(150) NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    ghi_chu    VARCHAR(500),
    created_at TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);
