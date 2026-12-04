-- ============================================================================
-- TRÌNH KÍCH HOẠT TỰ ĐỘNG CẬP NHẬT updated_at CHO CÁC BẢNG (24 BẢNG)
-- Yêu cầu hàm fn_cap_nhat_updated_at() đã được tạo
-- ============================================================================

CREATE OR REPLACE TRIGGER trg_tai_khoan_updated_at BEFORE UPDATE ON tai_khoan FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_dich_vu_updated_at BEFORE UPDATE ON dich_vu FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_thuoc_updated_at BEFORE UPDATE ON thuoc FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_phac_do_mau_updated_at BEFORE UPDATE ON phac_do_mau FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_khuyen_mai_updated_at BEFORE UPDATE ON khuyen_mai FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_phong_dieu_tri_updated_at BEFORE UPDATE ON phong_dieu_tri FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_san_pham_updated_at BEFORE UPDATE ON san_pham FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_benh_nhan_updated_at BEFORE UPDATE ON benh_nhan FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_nha_si_updated_at BEFORE UPDATE ON nha_si FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_nhan_vien_updated_at BEFORE UPDATE ON nhan_vien FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_giai_doan_phac_do_mau_updated_at BEFORE UPDATE ON giai_doan_phac_do_mau FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_bang_luong_updated_at BEFORE UPDATE ON bang_luong FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_khung_ca_lam_viec_updated_at BEFORE UPDATE ON khung_ca_lam_viec FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_ca_lam_viec_updated_at BEFORE UPDATE ON ca_lam_viec FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_phac_do_dieu_tri_updated_at BEFORE UPDATE ON phac_do_dieu_tri FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_lich_hen_updated_at BEFORE UPDATE ON lich_hen FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_ho_so_benh_an_updated_at BEFORE UPDATE ON ho_so_benh_an FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_hoa_don_updated_at BEFORE UPDATE ON hoa_don FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_giai_doan_phac_do_updated_at BEFORE UPDATE ON giai_doan_phac_do FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_dich_vu_dieu_tri_updated_at BEFORE UPDATE ON dich_vu_dieu_tri FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_don_thuoc_updated_at BEFORE UPDATE ON don_thuoc FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_vat_tu_su_dung_updated_at BEFORE UPDATE ON vat_tu_su_dung FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
CREATE OR REPLACE TRIGGER trg_chi_tiet_hoa_don_updated_at BEFORE UPDATE ON chi_tiet_hoa_don FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();

CREATE OR REPLACE TRIGGER trg_chi_tiet_don_thuoc_updated_at BEFORE UPDATE ON chi_tiet_don_thuoc FOR EACH ROW EXECUTE FUNCTION fn_cap_nhat_updated_at();
