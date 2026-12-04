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
