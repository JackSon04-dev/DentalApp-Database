-- ============================================================================
-- 02. DỊCH VỤ (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Lưu trữ danh mục các thủ thuật, dịch vụ nha khoa, đơn giá và thời lượng (11 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS dich_vu CASCADE;
CREATE TABLE dich_vu (
    id                     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_dich_vu             VARCHAR(20) UNIQUE,
    ten_dich_vu            VARCHAR(255) NOT NULL,
    gia                    DECIMAL(18, 2) NOT NULL DEFAULT 0,
    don_vi_tinh            VARCHAR(50) DEFAULT 'Lần',
    mo_ta                  TEXT,
    thong_tin_quy_trinh    TEXT,
    thoi_gian_du_kien_phut INTEGER DEFAULT 30,
    trang_thai             VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);
