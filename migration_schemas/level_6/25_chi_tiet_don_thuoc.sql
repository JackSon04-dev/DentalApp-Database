-- ============================================================================
-- 25. CHI TIẾT ĐƠN THUỐC (Tầng 6 - Chi tiết dòng đơn thuốc)
-- Từng loại thuốc cụ thể trong đơn kèm liều dùng dạng bản chụp lịch sử (16 cột)
-- Phụ thuộc: don_thuoc (RESTRICT), thuoc (SET NULL)
-- ============================================================================

DROP TABLE IF EXISTS chi_tiet_don_thuoc CASCADE;
CREATE TABLE chi_tiet_don_thuoc (
    id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    don_thuoc_id   UUID NOT NULL,
    thuoc_id       UUID,
    ten_thuoc      VARCHAR(200) NOT NULL,
    hoat_chat      VARCHAR(200),
    ham_luong      VARCHAR(100),
    dang_bao_che   VARCHAR(100),
    lieu_dung      VARCHAR(200),
    so_luong       INTEGER NOT NULL,
    don_vi_tinh    VARCHAR(50),
    so_lan_ngay    INTEGER,
    thoi_diem_uong VARCHAR(100),
    huong_dan      TEXT,
    ghi_chu        TEXT,
    created_at     TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at     TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_ctdt_don_thuoc
        FOREIGN KEY (don_thuoc_id) REFERENCES don_thuoc(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ctdt_thuoc
        FOREIGN KEY (thuoc_id) REFERENCES thuoc(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);
