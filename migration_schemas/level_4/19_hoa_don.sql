-- ============================================================================
-- 19. HÓA ĐƠN (Tầng 4 - Bệnh án lâm sàng và Hạch toán viện phí)
-- Ghi nhận nghĩa vụ tài chính phát sinh từ ca khám và thanh toán (19 cột)
-- Phụ thuộc: lich_hen, nhan_vien (tùy chọn), khuyen_mai (tùy chọn)
-- ============================================================================

DROP TABLE IF EXISTS hoa_don CASCADE;
CREATE TABLE hoa_don (
    id                     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_hoa_don             VARCHAR(30) UNIQUE,
    lich_hen_id            UUID NOT NULL,
    nhan_vien_id           UUID,
    khuyen_mai_id          UUID,
    phuong_thuc_thanh_toan VARCHAR(20),
    trang_thai_thanh_toan  VARCHAR(30) NOT NULL DEFAULT 'chua_thanh_toan',
    dot_thanh_toan         INTEGER NOT NULL DEFAULT 1,
    loai_hoa_don           VARCHAR(30) NOT NULL DEFAULT 'thanh_toan_truoc',
    tong_tien              DECIMAL(18, 2) NOT NULL DEFAULT 0,
    giam_gia               DECIMAL(18, 2) NOT NULL DEFAULT 0,
    phu_thu_chuyen_gia     DECIMAL(18, 2) NOT NULL DEFAULT 0,
    so_tien_thanh_toan     DECIMAL(18, 2) NOT NULL DEFAULT 0,
    ly_do_huy              TEXT,
    ghi_chu                TEXT,
    ngay_lap               TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    ngay_thanh_toan        TIMESTAMPTZ(6),
    created_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_hoa_don_lich_hen
        FOREIGN KEY (lich_hen_id) REFERENCES lich_hen(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_hoa_don_nhan_vien
        FOREIGN KEY (nhan_vien_id) REFERENCES nhan_vien(id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_hoa_don_khuyen_mai
        FOREIGN KEY (khuyen_mai_id) REFERENCES khuyen_mai(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
