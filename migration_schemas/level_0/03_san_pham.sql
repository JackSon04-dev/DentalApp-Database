-- ============================================================================
-- 03. Sáº¢N PHáº¨M (Level 0 - Báº£ng gá»‘c)
-- LÆ°u theo dáº¡ng báº£ng variant Ä‘Æ¡n (chá»‰ lÆ°u 1 báº£ng chá»©a thÃ´ng tin chi tiáº¿t)
-- Luá»“ng phá»¥: Quáº£n lÃ½ kho váº­t tÆ°, dá»¥ng cá»¥
-- ============================================================================

DROP TABLE IF EXISTS san_pham CASCADE;
CREATE TABLE san_pham (
    id                 UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_san_pham        VARCHAR(30) UNIQUE,
    ten_san_pham       VARCHAR(200) NOT NULL,
    loai               VARCHAR(50) NOT NULL
                       CHECK (loai IN ('vat_lieu_nha_khoa', 'dung_cu', 'vat_tu')),
    don_vi_tinh        VARCHAR(50) NOT NULL,
    gia_ban            DECIMAL(18, 2) NOT NULL DEFAULT 0
                       CHECK (gia_ban >= 0),
    so_luong_ton       INTEGER NOT NULL DEFAULT 0
                       CHECK (so_luong_ton >= 0),
    muc_ton_toi_thieu  INTEGER NOT NULL DEFAULT 0,
    dich_vu_id         UUID
                       REFERENCES dich_vu(id) ON DELETE SET NULL ON UPDATE CASCADE,
    mo_ta              TEXT,
    trang_thai         VARCHAR(20) NOT NULL DEFAULT 'hoat_dong'
                       CHECK (trang_thai IN ('hoat_dong', 'ngung_hoat_dong')),
    created_at         TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TRIGGER trg_san_pham_updated_at
    BEFORE UPDATE ON san_pham
    FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

