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
