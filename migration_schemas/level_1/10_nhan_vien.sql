-- ============================================================================
-- 10. NHÂN VIÊN (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Thông tin chức vụ và lương cơ bản của nhân viên lễ tân, thu ngân (15 cột)
-- Phụ thuộc: tai_khoan (1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS nhan_vien CASCADE;
CREATE TABLE nhan_vien (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tai_khoan_id UUID NOT NULL UNIQUE,
    ma_nhan_vien VARCHAR(30) UNIQUE,
    ho_ten       VARCHAR(150) NOT NULL,
    ngay_sinh    DATE,
    gioi_tinh    VARCHAR(10),
    sdt          VARCHAR(20) UNIQUE,
    email        VARCHAR(150) UNIQUE,
    dia_chi      VARCHAR(500),
    hinh_anh_url VARCHAR(500),
    chuc_vu      VARCHAR(30) NOT NULL,
    luong_co_ban DECIMAL(18, 2) NOT NULL DEFAULT 8000000,
    trang_thai   VARCHAR(20) NOT NULL DEFAULT 'dang_lam_viec',
    created_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_nhan_vien_tai_khoan
        FOREIGN KEY (tai_khoan_id) REFERENCES tai_khoan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
