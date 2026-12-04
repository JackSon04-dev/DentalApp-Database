-- ============================================================================
-- TỆP SQL NÂNG CẤP CƠ SỞ DỮ LIỆU (db_upgrade.sql) - Mục 4.3.1.2 (Bảng 4.15)
-- Tổng cộng: 41 đối tượng (chạy ngay sau schema.sql hoặc migration init)
--   1. Thành phần mở rộng (3): btree_gist, pg_trgm, pg_stat_statements
--   2. Ràng buộc CHECK (10)
--   3. Ràng buộc EXCLUDE (3)
--   4. Chỉ mục (13): 11 B-Tree + 2 GIN trigram
--   5. Hàm báo cáo (2): fn_doanh_thu_thuc_thu, fn_doanh_thu_theo_ngay
--   6. Hàm cho trình kích hoạt (2): fn_lich_hen_trong_ca, fn_audit_ghi_vet
--   7. Thủ tục lưu trữ (1): sp_hoan_tat_thanh_toan
--   8. Khung nhìn (2): vw_doanh_thu_dich_vu, vw_tai_khoan_an_toan
--   9. Vai trò & phân quyền (1): nhakhoa_bao_cao
--  10. Trình kích hoạt (4): trg_lich_hen_trong_ca + 3 audit triggers
-- ============================================================================

-- 1. THÀNH PHẦN MỞ RỘNG (3)
CREATE EXTENSION IF NOT EXISTS btree_gist;
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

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
