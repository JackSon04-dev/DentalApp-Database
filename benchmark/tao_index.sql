CREATE INDEX IF NOT EXISTS idx_hoa_don_lich_hen_id     ON hoa_don (lich_hen_id);
CREATE INDEX IF NOT EXISTS idx_vat_tu_su_dung_ho_so_id ON vat_tu_su_dung (ho_so_id);
ANALYZE hoa_don; ANALYZE vat_tu_su_dung;
