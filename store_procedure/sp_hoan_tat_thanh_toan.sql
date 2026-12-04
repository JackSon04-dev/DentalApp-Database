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
