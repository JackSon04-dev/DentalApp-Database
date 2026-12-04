-- ============================================================================
-- 05. KHUYẾN MÃI (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Quản lý các chương trình ưu đãi, mã giảm giá, mức giảm và thời hạn (12 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS khuyen_mai CASCADE;
CREATE TABLE khuyen_mai (
    id                    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_khuyen_mai         VARCHAR(30) NOT NULL UNIQUE,
    ten_chuong_trinh      VARCHAR(200) NOT NULL,
    loai_giam             VARCHAR(20) NOT NULL,
    gia_tri_giam          DECIMAL(18, 2) NOT NULL,
    ngay_bat_dau          DATE NOT NULL,
    ngay_ket_thuc         DATE NOT NULL,
    so_lan_su_dung_toi_da INTEGER,
    so_lan_da_su_dung     INTEGER NOT NULL DEFAULT 0,
    trang_thai            VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at            TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);
