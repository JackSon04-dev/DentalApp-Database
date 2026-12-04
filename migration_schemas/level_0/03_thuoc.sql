-- ============================================================================
-- 03. THUỐC (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Thư viện danh mục thuốc chuẩn y khoa phục vụ kê đơn (19 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS thuoc CASCADE;
CREATE TABLE thuoc (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_thuoc                VARCHAR(30) NOT NULL UNIQUE,
    ten_thuoc               VARCHAR(200) NOT NULL,
    ten_biet_duoc           VARCHAR(200),
    hoat_chat               VARCHAR(200),
    ham_luong               VARCHAR(100),
    dang_bao_che            VARCHAR(100),
    duong_dung              VARCHAR(50),
    don_vi_tinh             VARCHAR(50) NOT NULL,
    nhom_thuoc              VARCHAR(100),
    lieu_dung_mac_dinh      VARCHAR(200),
    so_lan_ngay_mac_dinh    INTEGER DEFAULT 2,
    thoi_diem_uong_mac_dinh VARCHAR(100),
    huong_dan_mac_dinh      TEXT,
    chong_chi_dinh          TEXT,
    gia_tham_khao           DECIMAL(18, 2) DEFAULT 0,
    trang_thai              VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at              TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at              TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);

-- Hai chỉ mục B-Tree cơ bản khai báo từ lược đồ Prisma
CREATE INDEX idx_thuoc_ten_thuoc ON thuoc (ten_thuoc);
CREATE INDEX idx_thuoc_hoat_chat ON thuoc (hoat_chat);
