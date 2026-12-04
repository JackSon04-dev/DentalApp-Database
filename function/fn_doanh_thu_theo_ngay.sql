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
