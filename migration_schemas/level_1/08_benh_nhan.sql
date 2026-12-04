-- ============================================================================
-- 08. BỆNH NHÂN (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Thông tin nhân khẩu học, tiền sử bệnh, dị ứng và điểm sức khỏe (17 cột)
-- Phụ thuộc: tai_khoan (tùy chọn, 0..1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS benh_nhan CASCADE;
CREATE TABLE benh_nhan (
    id                     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tai_khoan_id           UUID UNIQUE,
    ma_benh_nhan           VARCHAR(30) UNIQUE,
    ho_ten                 VARCHAR(150) NOT NULL,
    ngay_sinh              DATE,
    gioi_tinh              VARCHAR(10),
    sdt                    VARCHAR(20) UNIQUE,
    email                  VARCHAR(150) UNIQUE,
    dia_chi                VARCHAR(500),
    hinh_anh_url           VARCHAR(500),
    tien_su_benh           TEXT,
    di_ung                 TEXT,
    ghi_chu                TEXT,
    diem_suc_khoe_ban_dau  INTEGER DEFAULT 0,
    diem_suc_khoe_hien_tai INTEGER DEFAULT 0,
    created_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_benh_nhan_tai_khoan
        FOREIGN KEY (tai_khoan_id) REFERENCES tai_khoan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
