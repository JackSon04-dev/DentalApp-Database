-- ============================================================================
-- HÀM HỖ TRỢ: fn_cap_nhat_updated_at
-- Tự động cập nhật cột updated_at khi có thay đổi dữ liệu thực sự
-- (Bỏ qua nếu các cột dữ liệu khác không đổi để tránh ghi trùng audit_log)
-- ============================================================================

CREATE OR REPLACE FUNCTION fn_cap_nhat_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    IF (to_jsonb(NEW) - 'updated_at') IS DISTINCT FROM (to_jsonb(OLD) - 'updated_at') THEN
        NEW.updated_at = NOW();
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
