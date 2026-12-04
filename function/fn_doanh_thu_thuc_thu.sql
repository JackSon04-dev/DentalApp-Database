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
