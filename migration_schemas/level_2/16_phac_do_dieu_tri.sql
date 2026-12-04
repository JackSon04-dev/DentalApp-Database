-- ============================================================================
-- 16. PHÁC ĐỒ ĐIỀU TRỊ (Tầng 2 - Lịch biểu và Kế hoạch điều trị dài hạn)
-- Kế hoạch điều trị thực tế được cá nhân hóa cho từng bệnh nhân (15 cột)
-- Phụ thuộc: benh_nhan, nha_si, phac_do_mau (tùy chọn)
-- ============================================================================

DROP TABLE IF EXISTS phac_do_dieu_tri CASCADE;
CREATE TABLE phac_do_dieu_tri (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_phac_do              VARCHAR(30) UNIQUE,
    benh_nhan_id            UUID NOT NULL,
    nha_si_id               UUID NOT NULL,
    phac_do_mau_id          UUID,
    ten_phac_do             VARCHAR(200) NOT NULL,
    chan_doan_ban_dau       TEXT,
    trang_thai              VARCHAR(20) NOT NULL DEFAULT 'dang_dieu_tri',
    ngay_bat_dau            DATE,
    ngay_du_kien_hoan_thanh DATE,
    ngay_hoan_thanh_thuc_te DATE,
    ly_do_huy               TEXT,
    ghi_chu                 TEXT,
    created_at              TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at              TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_phac_do_benh_nhan
        FOREIGN KEY (benh_nhan_id) REFERENCES benh_nhan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_phac_do_nha_si
        FOREIGN KEY (nha_si_id) REFERENCES nha_si(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_phac_do_phac_do_mau
        FOREIGN KEY (phac_do_mau_id) REFERENCES phac_do_mau(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
