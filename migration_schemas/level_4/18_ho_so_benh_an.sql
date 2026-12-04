-- ============================================================================
-- 18. HỒ SƠ BỆNH ÁN (Tầng 4 - Bệnh án lâm sàng và Hạch toán viện phí)
-- Lưu trữ thông tin khám lâm sàng, chẩn đoán, kết quả điều trị (13 cột)
-- Phụ thuộc: lich_hen (1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS ho_so_benh_an CASCADE;
CREATE TABLE ho_so_benh_an (
    id                    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_ho_so              VARCHAR(30) UNIQUE,
    lich_hen_id           UUID NOT NULL UNIQUE,
    chan_doan             TEXT,
    phuong_phap_dieu_tri  TEXT,
    ket_qua               TEXT,
    loi_dan               TEXT,
    ngay_kham             DATE NOT NULL,
    ngay_tai_kham         DATE,
    tinh_trang_rang_mieng TEXT,
    ghi_chu               TEXT,
    created_at            TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_ho_so_lich_hen
        FOREIGN KEY (lich_hen_id) REFERENCES lich_hen(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
