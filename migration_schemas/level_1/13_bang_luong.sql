-- ============================================================================
-- 13. BẢNG LƯƠNG (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Bản ghi tổng hợp bảng tính lương hàng tháng của nhân sự (17 cột)
-- Phụ thuộc: tai_khoan (ON DELETE CASCADE)
-- ============================================================================

DROP TABLE IF EXISTS bang_luong CASCADE;
CREATE TABLE bang_luong (
    id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tai_khoan_id         UUID NOT NULL,
    thang                SMALLINT NOT NULL,
    nam                  SMALLINT NOT NULL,
    luong_co_ban         DECIMAL(18, 2) NOT NULL DEFAULT 0,
    so_ca_tieu_chuan     INTEGER NOT NULL DEFAULT 26,
    so_ca_thuc_te        INTEGER NOT NULL DEFAULT 0,
    so_ca_vang           INTEGER NOT NULL DEFAULT 0,
    don_gia_ca           DECIMAL(18, 2) NOT NULL DEFAULT 0,
    tien_luong_ca        DECIMAL(18, 2) NOT NULL DEFAULT 0,
    tien_bonus_hoc_vi    DECIMAL(18, 2) NOT NULL DEFAULT 0,
    tong_luong_thuc_nhan DECIMAL(18, 2) NOT NULL DEFAULT 0,
    trang_thai           VARCHAR(20) NOT NULL DEFAULT 'chua_chot',
    ngay_chot            TIMESTAMPTZ(6),
    ngay_chi_tra         TIMESTAMPTZ(6),
    created_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_bang_luong_nhan_su_thang_nam UNIQUE (tai_khoan_id, thang, nam),
    CONSTRAINT fk_bang_luong_tai_khoan
        FOREIGN KEY (tai_khoan_id) REFERENCES tai_khoan(id)
        ON DELETE CASCADE ON UPDATE CASCADE
);
