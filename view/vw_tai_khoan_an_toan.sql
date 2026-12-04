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
