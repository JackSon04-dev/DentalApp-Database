-- ============================================================================
-- 01. TÀI KHOẢN (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Quản trị thông tin xác thực, mật khẩu mã hóa và vai trò hệ thống (9 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS tai_khoan CASCADE;
CREATE TABLE tai_khoan (
    id                 UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username           VARCHAR(100) NOT NULL UNIQUE,
    password_hash      VARCHAR(255),
    google_id          VARCHAR(255) UNIQUE,
    loai_tai_khoan     VARCHAR(20)  NOT NULL,
    trang_thai         VARCHAR(20)  NOT NULL DEFAULT 'hoat_dong',
    refresh_token_hash VARCHAR(500),
    created_at         TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);
