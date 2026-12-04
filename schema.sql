-- ============================================================================
-- DENTAL CLINIC DATABASE (DENTALCARE) - FILE TỔNG HỢP IMPORT TOÀN BỘ CSDL
-- Đồng bộ theo Chương 4 Báo cáo Chuyên đề 1 (PostgreSQL 16)
-- Quy mô: 25 bảng, 315 cột, 35 khóa ngoại, chuẩn hóa 3NF
-- Bao gồm đầy đủ:
--   - Extensions: uuid-ossp, btree_gist, pg_trgm, pg_stat_statements
--   - 25 bảng phân theo 7 tầng phụ thuộc (Level 0 -> Level 6)
--   - 10 ràng buộc CHECK + 3 ràng buộc EXCLUDE USING gist
--   - 15 chỉ mục (2 B-Tree trên thuoc + 11 B-Tree bổ sung + 2 GIN trigram)
--   - 5 hàm (2 hàm báo cáo + 2 hàm trigger + 1 hàm cập nhật updated_at)
--   - 1 thủ tục lưu trữ (sp_hoan_tat_thanh_toan)
--   - 2 khung nhìn (vw_doanh_thu_dich_vu, vw_tai_khoan_an_toan)
--   - 1 vai trò báo cáo (nhakhoa_bao_cao) & phân quyền SELECT
--   - Các trình kích hoạt (trg_lich_hen_trong_ca, 3 audit triggers, updated_at)
-- Chạy duy nhất file này để khởi tạo toàn bộ CSDL trên PostgreSQL server.
-- ============================================================================

-- ============================================================================
-- FILE KHỞI TẠO: Extensions + Trigger Function cập nhật updated_at
-- Chạy file này ĐẦU TIÊN trước khi import bất kỳ table nào
-- Tham chiếu: Chương 4 (Mục 4.1.4.1, 4.3.1.2)
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS btree_gist;
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

-- Trigger function tự động cập nhật updated_at (bỏ qua nếu dòng không thay đổi)
CREATE OR REPLACE FUNCTION fn_cap_nhat_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    IF (to_jsonb(NEW) - 'updated_at') IS DISTINCT FROM (to_jsonb(OLD) - 'updated_at') THEN
        NEW.updated_at = NOW();
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- 01. TÀI KHOẢN (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Quản trị thông tin xác thực, mật khẩu mã hóa và vai trò hệ thống (9 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS tai_khoan CASCADE;
CREATE TABLE tai_khoan (
    id                 UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username           VARCHAR(100) NOT NULL UNIQUE,
    password_hash      VARCHAR(255),
    google_id          VARCHAR(255) UNIQUE,
    loai_tai_khoan     VARCHAR(20)  NOT NULL,
    trang_thai         VARCHAR(20)  NOT NULL DEFAULT 'hoat_dong',
    refresh_token_hash VARCHAR(500),
    created_at         TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);

-- ============================================================================
-- 02. DỊCH VỤ (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Lưu trữ danh mục các thủ thuật, dịch vụ nha khoa, đơn giá và thời lượng (11 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS dich_vu CASCADE;
CREATE TABLE dich_vu (
    id                     UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_dich_vu             VARCHAR(20) UNIQUE,
    ten_dich_vu            VARCHAR(255) NOT NULL,
    gia                    DECIMAL(18, 2) NOT NULL DEFAULT 0,
    don_vi_tinh            VARCHAR(50) DEFAULT 'Lần',
    mo_ta                  TEXT,
    thong_tin_quy_trinh    TEXT,
    thoi_gian_du_kien_phut INTEGER DEFAULT 30,
    trang_thai             VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);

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

-- ============================================================================
-- 04. PHÁC ĐỒ MẪU (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Chứa các quy trình điều trị nha khoa chuẩn hóa để tái sử dụng (7 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS phac_do_mau CASCADE;
CREATE TABLE phac_do_mau (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_phac_do_mau  VARCHAR(30) UNIQUE,
    ten_phac_do_mau VARCHAR(200) NOT NULL,
    mo_ta           TEXT,
    trang_thai      VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at      TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);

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

-- ============================================================================
-- 06. PHÒNG ĐIỀU TRỊ (Tầng 0 - Dữ liệu danh mục nền tảng)
-- Danh mục các phòng điều trị của phòng khám (7 cột)
-- Phụ thuộc: KHÔNG
-- ============================================================================

DROP TABLE IF EXISTS phong_dieu_tri CASCADE;
CREATE TABLE phong_dieu_tri (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_phong   VARCHAR(20) UNIQUE,
    ten_phong  VARCHAR(150) NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    ghi_chu    VARCHAR(500),
    created_at TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ(6) NOT NULL DEFAULT NOW()
);

-- ============================================================================
-- 07. SẢN PHẨM (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Quản lý danh mục vật tư tiêu hao, dụng cụ nha khoa và tồn kho (13 cột)
-- Phụ thuộc: dich_vu (tùy chọn)
-- ============================================================================

DROP TABLE IF EXISTS san_pham CASCADE;
CREATE TABLE san_pham (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_san_pham       VARCHAR(30) UNIQUE,
    ten_san_pham      VARCHAR(200) NOT NULL,
    loai              VARCHAR(50)  NOT NULL,
    don_vi_tinh       VARCHAR(50)  NOT NULL,
    gia_ban           DECIMAL(18, 2) NOT NULL DEFAULT 0,
    so_luong_ton      INTEGER NOT NULL DEFAULT 0,
    muc_ton_toi_thieu INTEGER NOT NULL DEFAULT 0,
    dich_vu_id        UUID,
    mo_ta             TEXT,
    trang_thai        VARCHAR(20) NOT NULL DEFAULT 'hoat_dong',
    created_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_san_pham_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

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

-- ============================================================================
-- 09. NHA SĨ (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Thông tin bằng cấp, chứng chỉ hành nghề, học vị và lương cơ bản (18 cột)
-- Phụ thuộc: tai_khoan (1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS nha_si CASCADE;
CREATE TABLE nha_si (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tai_khoan_id UUID NOT NULL UNIQUE,
    ma_nha_si    VARCHAR(30) UNIQUE,
    ho_ten       VARCHAR(150) NOT NULL,
    hoc_vi       VARCHAR(50)  NOT NULL DEFAULT 'BS',
    ngay_sinh    DATE,
    gioi_tinh    VARCHAR(10),
    sdt          VARCHAR(20) UNIQUE,
    email        VARCHAR(150) UNIQUE,
    dia_chi      VARCHAR(500),
    hinh_anh_url VARCHAR(500),
    chuyen_khoa  VARCHAR(100),
    gioi_thieu   TEXT,
    so_giay_phep VARCHAR(100),
    luong_co_ban DECIMAL(18, 2) NOT NULL DEFAULT 15000000,
    trang_thai   VARCHAR(20) NOT NULL DEFAULT 'dang_lam_viec',
    created_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_nha_si_tai_khoan
        FOREIGN KEY (tai_khoan_id) REFERENCES tai_khoan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ============================================================================
-- 10. NHÂN VIÊN (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Thông tin chức vụ và lương cơ bản của nhân viên lễ tân, thu ngân (15 cột)
-- Phụ thuộc: tai_khoan (1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS nhan_vien CASCADE;
CREATE TABLE nhan_vien (
    id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tai_khoan_id UUID NOT NULL UNIQUE,
    ma_nhan_vien VARCHAR(30) UNIQUE,
    ho_ten       VARCHAR(150) NOT NULL,
    ngay_sinh    DATE,
    gioi_tinh    VARCHAR(10),
    sdt          VARCHAR(20) UNIQUE,
    email        VARCHAR(150) UNIQUE,
    dia_chi      VARCHAR(500),
    hinh_anh_url VARCHAR(500),
    chuc_vu      VARCHAR(30) NOT NULL,
    luong_co_ban DECIMAL(18, 2) NOT NULL DEFAULT 8000000,
    trang_thai   VARCHAR(20) NOT NULL DEFAULT 'dang_lam_viec',
    created_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at   TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_nhan_vien_tai_khoan
        FOREIGN KEY (tai_khoan_id) REFERENCES tai_khoan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ============================================================================
-- 11. GIAI ĐOẠN PHÁC ĐỒ MẪU (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Chi tiết từng bước thực hiện tuần tự nằm trong phác đồ điều trị mẫu (9 cột)
-- Phụ thuộc: phac_do_mau
-- ============================================================================

DROP TABLE IF EXISTS giai_doan_phac_do_mau CASCADE;
CREATE TABLE giai_doan_phac_do_mau (
    id                       UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phac_do_mau_id           UUID NOT NULL,
    buoc_so                  INTEGER NOT NULL,
    ten_giai_doan            VARCHAR(200) NOT NULL,
    ten_dich_vu              VARCHAR(255),
    mo_ta                    TEXT,
    thoi_gian_nghi_giua_buoc VARCHAR(100),
    created_at               TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at               TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_buoc_so_giai_doan_mau UNIQUE (phac_do_mau_id, buoc_so),
    CONSTRAINT fk_gd_phac_do_mau_phac_do_mau
        FOREIGN KEY (phac_do_mau_id) REFERENCES phac_do_mau(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ============================================================================
-- 12. NHẬT KÝ KIỂM TOÁN (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Ghi nhận lịch sử các biến động dữ liệu trên hệ thống phục vụ truy vết (8 cột)
-- Phụ thuộc: tai_khoan (tùy chọn)
-- ============================================================================

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    id               UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nguoi_thuc_hien  UUID,
    bang_bi_thay_doi VARCHAR(100) NOT NULL,
    ban_ghi_id       UUID NOT NULL,
    hanh_dong        VARCHAR(20) NOT NULL,
    du_lieu_cu       JSONB,
    du_lieu_moi      JSONB,
    thoi_diem        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_audit_log_tai_khoan
        FOREIGN KEY (nguoi_thuc_hien) REFERENCES tai_khoan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ============================================================================
-- 13. BẢNG LƯƠNG (Tầng 1 - Hồ sơ đối tượng và chi tiết danh mục)
-- Bản ghi tổng hợp bảng tính lương hàng tháng của nhân sự (17 cột)
-- Phụ thuộc: tai_khoan (ON DELETE CASCADE)
-- ============================================================================

DROP TABLE IF EXISTS bang_luong CASCADE;
CREATE TABLE bang_luong (
    id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tai_khoan_id         UUID NOT NULL,
    thang                SMALLINT NOT NULL,
    nam                  SMALLINT NOT NULL,
    luong_co_ban         DECIMAL(18, 2) NOT NULL DEFAULT 0,
    so_ca_tieu_chuan     INTEGER NOT NULL DEFAULT 26,
    so_ca_thuc_te        INTEGER NOT NULL DEFAULT 0,
    so_ca_vang           INTEGER NOT NULL DEFAULT 0,
    don_gia_ca           DECIMAL(18, 2) NOT NULL DEFAULT 0,
    tien_luong_ca        DECIMAL(18, 2) NOT NULL DEFAULT 0,
    tien_bonus_hoc_vi    DECIMAL(18, 2) NOT NULL DEFAULT 0,
    tong_luong_thuc_nhan DECIMAL(18, 2) NOT NULL DEFAULT 0,
    trang_thai           VARCHAR(20) NOT NULL DEFAULT 'chua_chot',
    ngay_chot            TIMESTAMPTZ(6),
    ngay_chi_tra         TIMESTAMPTZ(6),
    created_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_bang_luong_nhan_su_thang_nam UNIQUE (tai_khoan_id, thang, nam),
    CONSTRAINT fk_bang_luong_tai_khoan
        FOREIGN KEY (tai_khoan_id) REFERENCES tai_khoan(id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ============================================================================
-- 14. KHUNG CA LÀM VIỆC (Tầng 2 - Lịch biểu và Kế hoạch điều trị dài hạn)
-- Ma trận phân ca trực mẫu lặp lại cố định theo các ngày trong tuần (9 cột)
-- Phụ thuộc: nha_si, phong_dieu_tri
-- ============================================================================

DROP TABLE IF EXISTS khung_ca_lam_viec CASCADE;
CREATE TABLE khung_ca_lam_viec (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    thu_trong_tuan    SMALLINT NOT NULL,
    gio_bat_dau       TIME(6)  NOT NULL,
    gio_ket_thuc      TIME(6)  NOT NULL,
    phong_dieu_tri_id UUID     NOT NULL,
    nha_si_id         UUID     NOT NULL,
    ghi_chu           VARCHAR(255),
    created_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_khung_ca_phong UNIQUE (thu_trong_tuan, gio_bat_dau, phong_dieu_tri_id),
    CONSTRAINT uq_khung_ca_nha_si UNIQUE (thu_trong_tuan, gio_bat_dau, nha_si_id),
    CONSTRAINT fk_khung_ca_nha_si
        FOREIGN KEY (nha_si_id) REFERENCES nha_si(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_khung_ca_phong
        FOREIGN KEY (phong_dieu_tri_id) REFERENCES phong_dieu_tri(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ============================================================================
-- 15. CA LÀM VIỆC (Tầng 2 - Lịch biểu và Kế hoạch điều trị dài hạn)
-- Lịch trực thực tế từng ngày gắn với một bác sĩ tại một phòng xác định (10 cột)
-- Phụ thuộc: nha_si, phong_dieu_tri
-- ============================================================================

DROP TABLE IF EXISTS ca_lam_viec CASCADE;
CREATE TABLE ca_lam_viec (
    id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nha_si_id         UUID    NOT NULL,
    phong_dieu_tri_id UUID    NOT NULL,
    ngay              DATE    NOT NULL,
    gio_bat_dau       TIME(6) NOT NULL,
    gio_ket_thuc      TIME(6) NOT NULL,
    trang_thai        VARCHAR(20) NOT NULL DEFAULT 'chua_dien_ra',
    ghi_chu           TEXT,
    created_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_ca_lam_viec_nha_si
        FOREIGN KEY (nha_si_id) REFERENCES nha_si(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ca_lam_viec_phong
        FOREIGN KEY (phong_dieu_tri_id) REFERENCES phong_dieu_tri(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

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

-- ============================================================================
-- 17. LỊCH HẸN (Tầng 3 - Giao dịch lịch hẹn)
-- Ghi nhận cuộc hẹn khám bệnh, liên kết bệnh nhân, ca trực và dịch vụ (15 cột)
-- Phụ thuộc: benh_nhan, ca_lam_viec, dich_vu, tai_khoan (nguoi_huy_id)
-- ============================================================================

DROP TABLE IF EXISTS lich_hen CASCADE;
CREATE TABLE lich_hen (
    id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ma_lich_hen          VARCHAR(30) UNIQUE,
    benh_nhan_id         UUID    NOT NULL,
    ca_lam_viec_id       UUID    NOT NULL,
    dich_vu_id           UUID    NOT NULL,
    ngay_hen             DATE    NOT NULL,
    gio_hen              TIME(6) NOT NULL,
    gio_ket_thuc_du_kien TIME(6) NOT NULL,
    trang_thai           VARCHAR(20) NOT NULL DEFAULT 'cho_xac_nhan',
    ly_do_huy            TEXT,
    nguoi_huy_id         UUID,
    ngay_huy             TIMESTAMPTZ(6),
    ghi_chu              TEXT,
    created_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_lich_hen_benh_nhan
        FOREIGN KEY (benh_nhan_id) REFERENCES benh_nhan(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lich_hen_ca_lam_viec
        FOREIGN KEY (ca_lam_viec_id) REFERENCES ca_lam_viec(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lich_hen_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_lich_hen_nguoi_huy
        FOREIGN KEY (nguoi_huy_id) REFERENCES tai_khoan(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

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

-- ============================================================================
-- 20. GIAI ĐOẠN PHÁC ĐỒ (Tầng 4 - Bệnh án lâm sàng và Hạch toán viện phí)
-- Các bước điều trị thực tế được triển khai theo tiến độ của bệnh nhân (14 cột)
-- Phụ thuộc: phac_do_dieu_tri, lich_hen (0..1 - 0..1)
-- ============================================================================

DROP TABLE IF EXISTS giai_doan_phac_do CASCADE;
CREATE TABLE giai_doan_phac_do (
    id                   UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    phac_do_id           UUID NOT NULL,
    buoc_so              INTEGER NOT NULL,
    ten_giai_doan        VARCHAR(200) NOT NULL,
    mo_ta                TEXT,
    mo_ta_vat_tu_dich_vu TEXT,
    lich_hen_id          UUID UNIQUE,
    trang_thai           VARCHAR(20) NOT NULL DEFAULT 'chua_thuc_hien',
    ngay_du_kien         DATE,
    ngay_thuc_hien       DATE,
    co_phat_sinh         BOOLEAN NOT NULL DEFAULT FALSE,
    ghi_chu              TEXT,
    created_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_buoc_so_giai_doan UNIQUE (phac_do_id, buoc_so),
    CONSTRAINT fk_gd_phac_do_phac_do
        FOREIGN KEY (phac_do_id) REFERENCES phac_do_dieu_tri(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_gd_phac_do_lich_hen
        FOREIGN KEY (lich_hen_id) REFERENCES lich_hen(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ============================================================================
-- 21. DỊCH VỤ ĐIỀU TRỊ (Tầng 5 - Chi tiết thực thi lâm sàng và Tiêu hao kho)
-- Chi tiết các thủ thuật y khoa đã thực hiện trên từng vị trí răng (9 cột)
-- Phụ thuộc: ho_so_benh_an, dich_vu
-- ============================================================================

DROP TABLE IF EXISTS dich_vu_dieu_tri CASCADE;
CREATE TABLE dich_vu_dieu_tri (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    ho_so_id    UUID    NOT NULL,
    dich_vu_id  UUID    NOT NULL,
    so_luong    INTEGER NOT NULL DEFAULT 1,
    don_gia     DECIMAL(18, 2) NOT NULL,
    vi_tri_rang VARCHAR(50),
    ghi_chu     TEXT,
    created_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_dvdt_ho_so
        FOREIGN KEY (ho_so_id) REFERENCES ho_so_benh_an(id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_dvdt_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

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

-- ============================================================================
-- 24. CHI TIẾT HÓA ĐƠN (Tầng 5 - Chi tiết thực thi lâm sàng và Tiêu hao kho)
-- Từng khoản mục cấu thành trên hóa đơn viện phí: dịch vụ và vật tư (14 cột)
-- Phụ thuộc: hoa_don (CASCADE), dich_vu (SET NULL), san_pham (SET NULL)
-- ============================================================================

DROP TABLE IF EXISTS chi_tiet_hoa_don CASCADE;
CREATE TABLE chi_tiet_hoa_don (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    hoa_don_id  UUID NOT NULL,
    dich_vu_id  UUID,
    san_pham_id UUID,
    loai_muc    VARCHAR(20)  NOT NULL DEFAULT 'dich_vu',
    ten_muc     VARCHAR(255) NOT NULL,
    don_vi_tinh VARCHAR(50),
    so_luong    INTEGER NOT NULL DEFAULT 1,
    don_gia     DECIMAL(18, 2) NOT NULL DEFAULT 0,
    thanh_tien  DECIMAL(18, 2) NOT NULL DEFAULT 0,
    vi_tri_rang VARCHAR(50),
    ghi_chu     TEXT,
    created_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMPTZ(6) NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_cthd_hoa_don
        FOREIGN KEY (hoa_don_id) REFERENCES hoa_don(id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cthd_dich_vu
        FOREIGN KEY (dich_vu_id) REFERENCES dich_vu(id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_cthd_san_pham
        FOREIGN KEY (san_pham_id) REFERENCES san_pham(id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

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

-- ============================================================================
-- 10 RÀNG BUỘC KIỂM TRA (CHECK CONSTRAINTS) - Mục 4.3.2.1 (Bảng 4.17)
-- Bảo vệ miền giá trị của tiền, số lượng, giờ, khuyến mãi và trạng thái bảng lương
-- ============================================================================

-- 1. Sản phẩm: tồn kho và giá bán không âm
ALTER TABLE san_pham
    ADD CONSTRAINT ck_san_pham_gia_ton
    CHECK (gia_ban >= 0 AND so_luong_ton >= 0 AND muc_ton_toi_thieu >= 0);

-- 2. Dịch vụ: giá dịch vụ không âm
ALTER TABLE dich_vu
    ADD CONSTRAINT ck_dich_vu_gia
    CHECK (gia >= 0);

-- 3. Hóa đơn: các cột số tiền không âm
ALTER TABLE hoa_don
    ADD CONSTRAINT ck_hoa_don_so_tien
    CHECK (tong_tien >= 0 AND giam_gia >= 0 AND phu_thu_chuyen_gia >= 0 AND so_tien_thanh_toan >= 0);

-- 4. Dịch vụ điều trị: số lượng dương, đơn giá không âm
ALTER TABLE dich_vu_dieu_tri
    ADD CONSTRAINT ck_dich_vu_dieu_tri_sl_gia
    CHECK (so_luong > 0 AND don_gia >= 0);

-- 5. Vật tư sử dụng: số lượng dương, đơn giá không âm
ALTER TABLE vat_tu_su_dung
    ADD CONSTRAINT ck_vat_tu_su_dung_sl_gia
    CHECK (so_luong > 0 AND don_gia >= 0);

-- 6. Ca làm việc: giờ kết thúc sau giờ bắt đầu
ALTER TABLE ca_lam_viec
    ADD CONSTRAINT ck_ca_lam_viec_gio
    CHECK (gio_ket_thuc > gio_bat_dau);

-- 7. Khung ca làm việc: giờ hợp lệ và thứ từ 2 đến 8
ALTER TABLE khung_ca_lam_viec
    ADD CONSTRAINT ck_khung_ca_gio_thu
    CHECK (gio_ket_thuc > gio_bat_dau AND thu_trong_tuan BETWEEN 2 AND 8);

-- 8. Lịch hẹn: giờ kết thúc dự kiến sau giờ hẹn
ALTER TABLE lich_hen
    ADD CONSTRAINT ck_lich_hen_gio
    CHECK (gio_ket_thuc_du_kien > gio_hen);

-- 9. Khuyến mãi: giá trị giảm, số lần dùng, ngày hợp lệ, phần trăm <= 100
ALTER TABLE khuyen_mai
    ADD CONSTRAINT ck_khuyen_mai_gia_tri
    CHECK (
        gia_tri_giam >= 0
        AND so_lan_da_su_dung >= 0
        AND ngay_ket_thuc >= ngay_bat_dau
        AND (loai_giam <> 'phan_tram' OR gia_tri_giam <= 100)
    );

-- 10. Bảng lương: tháng 1..12 và trạng thái nằm trong tập giá trị hợp lệ
ALTER TABLE bang_luong
    ADD CONSTRAINT ck_bang_luong_ky_trang_thai
    CHECK (
        thang BETWEEN 1 AND 12
        AND trang_thai IN ('chua_chot', 'da_chot', 'da_chi_tra')
    );

-- ============================================================================
-- 3 RÀNG BUỘC LOẠI TRỪ (EXCLUDE CONSTRAINTS) - Mục 4.3.2.2 (Bảng 4.18)
-- Yêu cầu extension btree_gist đã được cài đặt
-- Chống chồng giờ của bác sĩ, phòng điều trị và lịch hẹn bằng chỉ mục GiST
-- ============================================================================

-- 1. Chống chồng ca cho cùng 1 nha sĩ (mọi ca)
ALTER TABLE ca_lam_viec
    ADD CONSTRAINT ex_ca_lam_viec_nha_si
    EXCLUDE USING gist (
        nha_si_id WITH =,
        tsrange(ngay + gio_bat_dau, ngay + gio_ket_thuc) WITH &&
    );

-- 2. Chống chồng ca cho cùng 1 phòng điều trị (mọi ca)
ALTER TABLE ca_lam_viec
    ADD CONSTRAINT ex_ca_lam_viec_phong
    EXCLUDE USING gist (
        phong_dieu_tri_id WITH =,
        tsrange(ngay + gio_bat_dau, ngay + gio_ket_thuc) WITH &&
    );

-- 3. Chống chồng giờ lịch hẹn trong cùng ca (chỉ lịch hẹn còn hiệu lực: ngay_huy IS NULL)
ALTER TABLE lich_hen
    ADD CONSTRAINT ex_lich_hen_trung_gio
    EXCLUDE USING gist (
        ca_lam_viec_id WITH =,
        tsrange(ngay_hen + gio_hen, ngay_hen + gio_ket_thuc_du_kien) WITH &&
    ) WHERE (ngay_huy IS NULL);

-- ============================================================================
-- 11 CHỈ MỤC B-TREE BỔ SUNG - Mục 4.3.3.1 (Bảng 4.20)
-- Đặt trên khóa ngoại của các bảng giao dịch lớn và các cột lọc/sắp xếp nóng
-- ============================================================================

-- 1. Lịch sử lịch hẹn của một bệnh nhân, mới nhất trước
CREATE INDEX idx_lich_hen_benh_nhan_ngay
    ON lich_hen (benh_nhan_id, ngay_hen DESC);

-- 2. Các lịch hẹn trong một ca; kiểm tra khóa ngoại
CREATE INDEX idx_lich_hen_ca_lam_viec_id
    ON lich_hen (ca_lam_viec_id);

-- 3. Danh sách lịch hẹn trong ngày theo trạng thái
CREATE INDEX idx_lich_hen_ngay_trang_thai
    ON lich_hen (ngay_hen, trang_thai);

-- 4. Ca làm việc theo ngày và theo bác sĩ
CREATE INDEX idx_ca_lam_viec_ngay_nha_si
    ON ca_lam_viec (ngay, nha_si_id);

-- 5. Hóa đơn của một lịch hẹn; đếm các đợt thanh toán còn lại
CREATE INDEX idx_hoa_don_lich_hen_id
    ON hoa_don (lich_hen_id);

-- 6. Chỉ mục một phần kèm INCLUDE cho báo cáo doanh thu thực thu (Index-Only Scan)
CREATE INDEX idx_hoa_don_da_thanh_toan
    ON hoa_don (ngay_thanh_toan)
    INCLUDE (so_tien_thanh_toan, phuong_thuc_thanh_toan)
    WHERE (trang_thai_thanh_toan = 'da_thanh_toan');

-- 7. Các dòng chi tiết của một hóa đơn
CREATE INDEX idx_chi_tiet_hoa_don_hoa_don_id
    ON chi_tiet_hoa_don (hoa_don_id);

-- 8. Dịch vụ đã thực hiện trong một hồ sơ bệnh án
CREATE INDEX idx_dich_vu_dieu_tri_ho_so_id
    ON dich_vu_dieu_tri (ho_so_id);

-- 9. Vật tư đã dùng trong một hồ sơ; gom số lượng khi trừ kho
CREATE INDEX idx_vat_tu_su_dung_ho_so_id
    ON vat_tu_su_dung (ho_so_id);

-- 10. Các dòng thuốc của một đơn
CREATE INDEX idx_chi_tiet_don_thuoc_don_thuoc_id
    ON chi_tiet_don_thuoc (don_thuoc_id);

-- 11. Lịch sử thay đổi của một bản ghi trong nhật ký kiểm toán, mới nhất trước
CREATE INDEX idx_audit_log_bang_ban_ghi
    ON audit_log (bang_bi_thay_doi, ban_ghi_id, thoi_diem DESC);

-- ============================================================================
-- 2 CHỈ MỤC GIN TRIGRAM CHO TÌM KIẾM THUỐC - Mục 4.3.3.2
-- Yêu cầu extension pg_trgm đã được cài đặt
-- Phục vụ tìm kiếm chứa chuỗi con (ILIKE '%...%') và hàm similarity()
-- ============================================================================

-- 12. Tìm kiếm tên thuốc theo chuỗi con / độ tương tự
CREATE INDEX idx_thuoc_ten_thuoc_trgm
    ON thuoc USING gin (ten_thuoc gin_trgm_ops);

-- 13. Tìm kiếm hoạt chất thuốc theo chuỗi con / độ tương tự
CREATE INDEX idx_thuoc_hoat_chat_trgm
    ON thuoc USING gin (hoat_chat gin_trgm_ops);

-- ============================================================================
-- HÀM BÁO CÁO: fn_doanh_thu_thuc_thu (Mục 4.3.4.1)
-- Tính doanh thu thực thu trong nửa khoảng [p_tu, p_den) và tỷ lệ tăng trưởng
-- so với kỳ liền trước có cùng độ dài [p_tu - (p_den - p_tu), p_tu)
-- ============================================================================

CREATE OR REPLACE FUNCTION fn_doanh_thu_thuc_thu(p_tu timestamptz, p_den timestamptz)
RETURNS TABLE (
    doanh_thu          numeric,
    doanh_thu_ky_truoc numeric,
    ty_le_tang_truong  numeric,
    so_hoa_don         bigint
)
LANGUAGE plpgsql STABLE AS $$
DECLARE
    v_hien  numeric;
    v_truoc numeric;
    v_so    bigint;
BEGIN
    IF p_tu IS NULL OR p_den IS NULL OR p_den <= p_tu THEN
        RAISE EXCEPTION 'Khoảng thời gian không hợp lệ: p_tu=%, p_den=%', p_tu, p_den
            USING ERRCODE = '22023';
    END IF;

    -- Kỳ hiện tại: nửa khoảng [p_tu, p_den)
    SELECT COALESCE(SUM(h.so_tien_thanh_toan), 0), COUNT(*)
    INTO v_hien, v_so
    FROM hoa_don h
    WHERE h.trang_thai_thanh_toan = 'da_thanh_toan'
      AND h.ngay_thanh_toan >= p_tu
      AND h.ngay_thanh_toan < p_den;

    -- Kỳ trước: khoảng liền trước, cùng độ dài
    SELECT COALESCE(SUM(h.so_tien_thanh_toan), 0)
    INTO v_truoc
    FROM hoa_don h
    WHERE h.trang_thai_thanh_toan = 'da_thanh_toan'
      AND h.ngay_thanh_toan >= p_tu - (p_den - p_tu)
      AND h.ngay_thanh_toan < p_tu;

    RETURN QUERY SELECT
        v_hien,
        v_truoc,
        CASE WHEN v_truoc = 0
            THEN (CASE WHEN v_hien > 0 THEN 100 ELSE 0 END)::numeric
            ELSE ROUND((v_hien - v_truoc) / v_truoc * 100, 1)
        END,
        v_so;
END;
$$;

-- ============================================================================
-- HÀM BÁO CÁO: fn_doanh_thu_theo_ngay (Mục 4.3.4.2)
-- Trả về mỗi ngày một dòng gồm ngày, doanh thu và số hóa đơn (đóng hai đầu)
-- Lưu ý: Kết nối ứng dụng cần thiết lập múi giờ Asia/Ho_Chi_Minh
-- ============================================================================

CREATE OR REPLACE FUNCTION fn_doanh_thu_theo_ngay(p_tu date, p_den date)
RETURNS TABLE (
    ngay       date,
    doanh_thu  numeric,
    so_hoa_don bigint
)
LANGUAGE sql STABLE AS $$
    SELECT d::date,
           COALESCE(SUM(h.so_tien_thanh_toan), 0),
           COUNT(h.id)
    FROM generate_series(p_tu, p_den, interval '1 day') AS d
    LEFT JOIN hoa_don h
        ON h.trang_thai_thanh_toan = 'da_thanh_toan'
       AND h.ngay_thanh_toan >= d::date
       AND h.ngay_thanh_toan < d::date + 1
    GROUP BY d
    ORDER BY d;
$$;

-- ============================================================================
-- HÀM CHO TRÌNH KÍCH HOẠT: fn_lich_hen_trong_ca (Mục 4.3.2.3)
-- Kiểm tra lịch hẹn phải nằm đúng ngày và trong khung giờ của ca làm việc
-- ============================================================================

CREATE OR REPLACE FUNCTION fn_lich_hen_trong_ca() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE
    v_ca ca_lam_viec%ROWTYPE;
BEGIN
    SELECT * INTO v_ca FROM ca_lam_viec WHERE id = NEW.ca_lam_viec_id;
    IF NOT FOUND THEN
        RETURN NEW; -- khóa ngoại sẽ báo lỗi riêng
    END IF;

    IF NEW.ngay_hen <> v_ca.ngay
       OR NEW.gio_hen < v_ca.gio_bat_dau
       OR NEW.gio_ket_thuc_du_kien > v_ca.gio_ket_thuc THEN
        RAISE EXCEPTION 'Lịch hẹn % %-% nằm ngoài ca làm việc ngày % (% - %)',
            NEW.ngay_hen, NEW.gio_hen, NEW.gio_ket_thuc_du_kien,
            v_ca.ngay, v_ca.gio_bat_dau, v_ca.gio_ket_thuc
            USING ERRCODE = '23514';
    END IF;

    RETURN NEW;
END;
$$;

-- ============================================================================
-- HÀM CHO TRÌNH KÍCH HOẠT: fn_audit_ghi_vet (Mục 4.3.6.1)
-- Ghi nhật ký kiểm toán tự động khi UPDATE hoặc DELETE trên các bảng nhạy cảm
-- Đọc biến phiên app.user_id qua current_setting('app.user_id', true)
-- ============================================================================

CREATE OR REPLACE FUNCTION fn_audit_ghi_vet() RETURNS trigger
LANGUAGE plpgsql AS $$
DECLARE
    v_nguoi uuid := NULLIF(current_setting('app.user_id', true), '')::uuid;
BEGIN
    IF TG_OP = 'UPDATE' THEN
        IF to_jsonb(OLD) = to_jsonb(NEW) THEN
            RETURN NEW; -- cập nhật không đổi giá trị: không ghi
        END IF;

        INSERT INTO audit_log (nguoi_thuc_hien, bang_bi_thay_doi, ban_ghi_id,
                               hanh_dong, du_lieu_cu, du_lieu_moi)
        VALUES (v_nguoi, TG_TABLE_NAME, NEW.id, 'UPDATE', to_jsonb(OLD), to_jsonb(NEW));
        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO audit_log (nguoi_thuc_hien, bang_bi_thay_doi, ban_ghi_id,
                               hanh_dong, du_lieu_cu, du_lieu_moi)
        VALUES (v_nguoi, TG_TABLE_NAME, OLD.id, 'DELETE', to_jsonb(OLD), NULL);
        RETURN OLD;
    END IF;

    RETURN NULL;
END;
$$;

-- ============================================================================
-- THỦ TỤC LƯU TRỮ: sp_hoan_tat_thanh_toan (Mục 4.3.5.1)
-- Thực hiện trọn vẹn trong một giao dịch:
--   Bước 1: Khóa hóa đơn (FOR UPDATE), xử lý idempotent nếu đã thanh toán,
--           khóa dòng lịch hẹn (FOR UPDATE) tránh tranh chấp đồng thời
--   Bước 2: Ghi nhận thanh toán vào hoa_don; dừng nếu còn đợt thanh toán khác
--   Bước 3: Trừ kho vật tư theo thứ tự san_pham_id tăng dần (tránh deadlock)
--   Bước 4: Đóng ca khám (lich_hen.trang_thai = 'hoan_thanh')
-- Mã lỗi: 22023 (số tiền không hợp lệ), P0002 (không thấy hóa đơn), 23514 (thiếu tồn)
-- ============================================================================

CREATE OR REPLACE PROCEDURE sp_hoan_tat_thanh_toan(
    p_hoa_don_id   uuid,
    p_nhan_vien_id uuid,
    p_phuong_thuc  varchar,
    p_so_tien      numeric
)
LANGUAGE plpgsql AS $$
DECLARE
    v_hd      hoa_don%ROWTYPE;
    v_tt_lich varchar;
    r         record;
BEGIN
    -- Kiểm tra đầu vào
    IF p_so_tien IS NULL OR p_so_tien < 0 THEN
        RAISE EXCEPTION 'Số tiền thực thu không hợp lệ: %', p_so_tien
            USING ERRCODE = '22023';
    END IF;

    -- Bước 1: Khóa hóa đơn
    SELECT * INTO v_hd FROM hoa_don WHERE id = p_hoa_don_id FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Không tìm thấy hóa đơn %', p_hoa_don_id
            USING ERRCODE = 'P0002';
    END IF;

    -- Đã thanh toán: chỉ cập nhật phương thức, không trừ kho lần hai
    IF v_hd.trang_thai_thanh_toan = 'da_thanh_toan' THEN
        UPDATE hoa_don
        SET phuong_thuc_thanh_toan = p_phuong_thuc,
            updated_at             = now()
        WHERE id = p_hoa_don_id;
        RETURN;
    END IF;

    -- Khóa dòng lịch hẹn để các đợt thanh toán của cùng lịch hẹn xử lý lần lượt
    SELECT trang_thai INTO v_tt_lich
    FROM lich_hen WHERE id = v_hd.lich_hen_id FOR UPDATE;

    -- Bước 2: Ghi nhận thanh toán
    UPDATE hoa_don
    SET trang_thai_thanh_toan  = 'da_thanh_toan',
        phuong_thuc_thanh_toan = p_phuong_thuc,
        so_tien_thanh_toan     = p_so_tien,
        nhan_vien_id           = p_nhan_vien_id,
        ngay_thanh_toan        = now(),
        updated_at             = now()
    WHERE id = p_hoa_don_id;

    -- Còn đợt thanh toán khác chưa thu: dừng, ca khám chưa đóng
    IF EXISTS (
        SELECT 1 FROM hoa_don
        WHERE lich_hen_id = v_hd.lich_hen_id
          AND id <> p_hoa_don_id
          AND trang_thai_thanh_toan = 'chua_thanh_toan'
    ) THEN
        RETURN;
    END IF;

    -- Đã hoàn thành trước đó: không trừ kho lặp
    IF v_tt_lich = 'hoan_thanh' THEN
        RETURN;
    END IF;

    -- Bước 3: Trừ kho theo san_pham_id tăng dần để tránh khóa chết (deadlock)
    FOR r IN
        SELECT vt.san_pham_id, SUM(vt.so_luong)::int AS can_tru
        FROM vat_tu_su_dung vt
        JOIN ho_so_benh_an hs ON hs.id = vt.ho_so_id
        WHERE hs.lich_hen_id = v_hd.lich_hen_id
        GROUP BY vt.san_pham_id
        ORDER BY vt.san_pham_id
    LOOP
        UPDATE san_pham
        SET so_luong_ton = so_luong_ton - r.can_tru,
            updated_at   = now()
        WHERE id = r.san_pham_id AND so_luong_ton >= r.can_tru;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Không đủ tồn kho cho sản phẩm %', r.san_pham_id
                USING ERRCODE = '23514';
        END IF;
    END LOOP;

    -- Bước 4: Đóng ca khám
    UPDATE lich_hen
    SET trang_thai = 'hoan_thanh',
        updated_at = now()
    WHERE id = v_hd.lich_hen_id;
END;
$$;

-- ============================================================================
-- KHUNG NHÌN BÁO CÁO: vw_doanh_thu_dich_vu (Mục 4.3.4.3)
-- Hợp nhất doanh thu phát sinh từ dịch vụ điều trị và vật tư sử dụng theo dịch vụ
-- ============================================================================

CREATE OR REPLACE VIEW vw_doanh_thu_dich_vu AS
    SELECT 'dich_vu'::text AS nguon,
           dv.id AS dich_vu_id,
           dv.ten_dich_vu,
           hs.ngay_kham,
           dt.so_luong,
           dt.don_gia,
           dt.so_luong * dt.don_gia AS thanh_tien
    FROM dich_vu_dieu_tri dt
    JOIN dich_vu dv ON dv.id = dt.dich_vu_id
    JOIN ho_so_benh_an hs ON hs.id = dt.ho_so_id
    UNION ALL
    SELECT 'vat_tu'::text,
           dv.id,
           dv.ten_dich_vu,
           hs.ngay_kham,
           vt.so_luong,
           vt.don_gia,
           vt.so_luong * vt.don_gia
    FROM vat_tu_su_dung vt
    JOIN san_pham sp ON sp.id = vt.san_pham_id
    JOIN dich_vu dv ON dv.id = sp.dich_vu_id
    JOIN ho_so_benh_an hs ON hs.id = vt.ho_so_id;

-- ============================================================================
-- KHUNG NHÌN BẢO MẬT: vw_tai_khoan_an_toan (Mục 4.3.4.3)
-- Che chắn các trường nhạy cảm (password_hash, google_id, refresh_token_hash)
-- ============================================================================

CREATE OR REPLACE VIEW vw_tai_khoan_an_toan AS
    SELECT id,
           username,
           loai_tai_khoan,
           trang_thai,
           created_at,
           updated_at
    FROM tai_khoan; -- không chứa password_hash, google_id, refresh_token_hash

-- ============================================================================
-- PHÂN QUYỀN BÁO CÁO: nhakhoa_bao_cao (Mục 4.3.4.3)
-- Vai trò NOLOGIN chỉ có quyền SELECT tối thiểu trên hai khung nhìn báo cáo
-- ============================================================================

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'nhakhoa_bao_cao') THEN
        CREATE ROLE nhakhoa_bao_cao NOLOGIN;
    END IF;
END $$;

GRANT SELECT ON vw_doanh_thu_dich_vu, vw_tai_khoan_an_toan TO nhakhoa_bao_cao;

-- ============================================================================
-- TRÌNH KÍCH HOẠT KIỂM TRA LỊCH HẸN NẰM TRONG CA - Mục 4.3.2.3
-- Yêu cầu hàm fn_lich_hen_trong_ca() đã được tạo (xem function/fn_lich_hen_trong_ca.sql)
-- ============================================================================

CREATE OR REPLACE TRIGGER trg_lich_hen_trong_ca
    BEFORE INSERT OR UPDATE OF ca_lam_viec_id, ngay_hen, gio_hen, gio_ket_thuc_du_kien
    ON lich_hen
    FOR EACH ROW EXECUTE FUNCTION fn_lich_hen_trong_ca();

-- ============================================================================
-- 3 TRÌNH KÍCH HOẠT GHI VẾT KIỂM TOÁN (AUDIT TRIGGERS) - Mục 4.3.6.1 (Bảng 4.23)
-- Yêu cầu hàm fn_audit_ghi_vet() đã được tạo (xem function/fn_audit_ghi_vet.sql)
-- Gắn trên 3 bảng nhạy cảm: ho_so_benh_an, hoa_don, bang_luong
-- ============================================================================

CREATE OR REPLACE TRIGGER trg_ho_so_benh_an_audit
    AFTER UPDATE OR DELETE ON ho_so_benh_an
    FOR EACH ROW EXECUTE FUNCTION fn_audit_ghi_vet();

CREATE OR REPLACE TRIGGER trg_hoa_don_audit
    AFTER UPDATE OR DELETE ON hoa_don
    FOR EACH ROW EXECUTE FUNCTION fn_audit_ghi_vet();

CREATE OR REPLACE TRIGGER trg_bang_luong_audit
    AFTER UPDATE OR DELETE ON bang_luong
    FOR EACH ROW EXECUTE FUNCTION fn_audit_ghi_vet();

-- ============================================================================
-- TRÌNH KÍCH HOẠT TỰ ĐỘNG CẬP NHẬT updated_at CHO CÁC BẢNG (24 BẢNG)
-- Yêu cầu hàm fn_cap_nhat_updated_at() đã được tạo
-- ============================================================================

CREATE OR REPLACE TRIGGER trg_tai_khoan_updated_at BEFORE UPDATE ON tai_khoan FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_dich_vu_updated_at BEFORE UPDATE ON dich_vu FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_thuoc_updated_at BEFORE UPDATE ON thuoc FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_phac_do_mau_updated_at BEFORE UPDATE ON phac_do_mau FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_khuyen_mai_updated_at BEFORE UPDATE ON khuyen_mai FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_phong_dieu_tri_updated_at BEFORE UPDATE ON phong_dieu_tri FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_san_pham_updated_at BEFORE UPDATE ON san_pham FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_benh_nhan_updated_at BEFORE UPDATE ON benh_nhan FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_nha_si_updated_at BEFORE UPDATE ON nha_si FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_nhan_vien_updated_at BEFORE UPDATE ON nhan_vien FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_giai_doan_phac_do_mau_updated_at BEFORE UPDATE ON giai_doan_phac_do_mau FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_bang_luong_updated_at BEFORE UPDATE ON bang_luong FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_khung_ca_lam_viec_updated_at BEFORE UPDATE ON khung_ca_lam_viec FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_ca_lam_viec_updated_at BEFORE UPDATE ON ca_lam_viec FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_phac_do_dieu_tri_updated_at BEFORE UPDATE ON phac_do_dieu_tri FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_lich_hen_updated_at BEFORE UPDATE ON lich_hen FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_ho_so_benh_an_updated_at BEFORE UPDATE ON ho_so_benh_an FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_hoa_don_updated_at BEFORE UPDATE ON hoa_don FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_giai_doan_phac_do_updated_at BEFORE UPDATE ON giai_doan_phac_do FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_dich_vu_dieu_tri_updated_at BEFORE UPDATE ON dich_vu_dieu_tri FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_don_thuoc_updated_at BEFORE UPDATE ON don_thuoc FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_vat_tu_su_dung_updated_at BEFORE UPDATE ON vat_tu_su_dung FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_chi_tiet_hoa_don_updated_at BEFORE UPDATE ON chi_tiet_hoa_don FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_chi_tiet_don_thuoc_updated_at BEFORE UPDATE ON chi_tiet_don_thuoc FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
