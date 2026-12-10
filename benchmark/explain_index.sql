-- ============================================================================
-- SO SÁNH KẾ HOẠCH THỰC THI: CÓ INDEX vs KHÔNG INDEX
-- Chạy được trong DBeaver (Alt+X) hoặc psql. Không làm thay đổi dữ liệu.
-- Phần "không index" bọc trong BEGIN ... ROLLBACK: DROP INDEX được hoàn tác.
-- ============================================================================

-- ===== A. CÓ INDEX (kỳ vọng: Index Scan / Bitmap Index Scan) =====
EXPLAIN (ANALYZE, BUFFERS)
SELECT 1 FROM hoa_don
WHERE lich_hen_id = md5('LH95000')::uuid
  AND id <> md5('HD95000')::uuid
  AND trang_thai_thanh_toan = 'chua_thanh_toan';

EXPLAIN (ANALYZE, BUFFERS)
SELECT vt.san_pham_id, SUM(vt.so_luong)::int
FROM vat_tu_su_dung vt
JOIN ho_so_benh_an hs ON hs.id = vt.ho_so_id
WHERE hs.lich_hen_id = md5('LH95000')::uuid
GROUP BY vt.san_pham_id ORDER BY vt.san_pham_id;

-- ===== B. KHÔNG INDEX (kỳ vọng: Seq Scan trên 100k / 200k dòng) =====
BEGIN;
DROP INDEX idx_hoa_don_lich_hen_id;
DROP INDEX idx_vat_tu_su_dung_ho_so_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT 1 FROM hoa_don
WHERE lich_hen_id = md5('LH95000')::uuid
  AND id <> md5('HD95000')::uuid
  AND trang_thai_thanh_toan = 'chua_thanh_toan';

EXPLAIN (ANALYZE, BUFFERS)
SELECT vt.san_pham_id, SUM(vt.so_luong)::int
FROM vat_tu_su_dung vt
JOIN ho_so_benh_an hs ON hs.id = vt.ho_so_id
WHERE hs.lich_hen_id = md5('LH95000')::uuid
GROUP BY vt.san_pham_id ORDER BY vt.san_pham_id;

ROLLBACK;  -- 2 chỉ mục được khôi phục
