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
