-- ============================================================================
-- 22. ĐƠN THUỐC (Tầng 5 - Chi tiết thực thi lâm sàng và Tiêu hao kho)
-- Phiếu kê đơn thuốc ngoại trú được lập trong buổi khám bệnh (11 cột)
-- Phụ thuộc: ho_so_benh_an, nha_si
-- ============================================================================

DROP TABLE IF EXISTS don_thuoc CASCADE;
CREATE TABLE don_thuoc (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_don_thuoc VARCHAR(30) UNIQUE,
    ho_so_id     UUID NOT NULL,
    nha_si_id    UUID NOT NULL,
    ngay_ke      DATE NOT NULL,
    so_ngay_dung INTEGER,
    chan_doan    TEXT,
    loi_dan      TEXT,
    ghi_chu      TEXT,
    created_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_don_thuoc_ho_so
        FOREIGN KEY (ho_so_id) REFERENCES ho_so_benh_an(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_don_thuoc_nha_si
        FOREIGN KEY (nha_si_id) REFERENCES nha_si(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
