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
