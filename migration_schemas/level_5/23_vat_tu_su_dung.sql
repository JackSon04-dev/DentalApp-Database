-- ============================================================================
-- 23. VẬT TƯ SỬ DỤNG (Tầng 5 - Chi tiết thực thi lâm sàng và Tiêu hao kho)
-- Danh sách vật tư tiêu hao thực tế đã dùng trong ca khám (8 cột)
-- Phụ thuộc: ho_so_benh_an, san_pham
-- ============================================================================

DROP TABLE IF EXISTS vat_tu_su_dung CASCADE;
CREATE TABLE vat_tu_su_dung (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ho_so_id    UUID    NOT NULL,
    san_pham_id UUID    NOT NULL,
    so_luong    INTEGER NOT NULL,
    don_gia     DECIMAL(18, 2) NOT NULL DEFAULT 0,
    ghi_chu     VARCHAR(500),
    created_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_vtsd_ho_so
        FOREIGN KEY (ho_so_id) REFERENCES ho_so_benh_an(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_vtsd_san_pham
        FOREIGN KEY (san_pham_id) REFERENCES san_pham(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
