-- ============================================================================
-- 09. NHA SĨ (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Thông tin bằng cấp, chứng chỉ hành nghề, học vị và lương cơ bản (18 cột)
-- Phụ thuộc: tai_khoan (1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS nha_si CASCADE;
CREATE TABLE nha_si (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tai_khoan_id UUID NOT NULL UNIQUE,
    ma_nha_si    VARCHAR(30) UNIQUE,
    ho_ten       VARCHAR(150) NOT NULL,
    hoc_vi       VARCHAR(50)  NOT NULL DEFAULT 'BS',
    ngay_sinh    DATE,
    gioi_tinh    VARCHAR(10),
    sdt          VARCHAR(20) UNIQUE,
    email        VARCHAR(150) UNIQUE,
    dia_chi      VARCHAR(500),
    hinh_anh_url VARCHAR(500),
    chuyen_khoa  VARCHAR(100),
    gioi_thieu   TEXT,
    so_giay_phep VARCHAR(100),
    luong_co_ban DECIMAL(18, 2) NOT NULL DEFAULT 15000000,
    trang_thai   VARCHAR(20) NOT NULL DEFAULT 'dang_lam_viec',
    created_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_nha_si_tai_khoan
        FOREIGN KEY (tai_khoan_id) REFERENCES tai_khoan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
