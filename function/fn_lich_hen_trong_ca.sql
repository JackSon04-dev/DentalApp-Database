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
