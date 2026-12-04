-- ============================================================================
-- 3 RÀNG BUỘC LOẠI TRỪ (EXCLUDE CONSTRAINTS) - Mục 4.3.2.2 (Bảng 4.18)
-- Yêu cầu extension btree_gist đã được cài đặt
-- Chống chồng giờ của bác sĩ, phòng điều trị và lịch hẹn bằng chỉ mục GiST
-- ============================================================================

-- 1. Chống chồng ca cho cùng 1 nha sĩ (mọi ca)
ALTER TABLE ca_lam_viec
    ADD CONSTRAINT ex_ca_lam_viec_nha_si
    EXCLUDE USING gist (
        nha_si_id WITH =,
        tsrange(ngay + gio_bat_dau, ngay + gio_ket_thuc) WITH &&
    );

-- 2. Chống chồng ca cho cùng 1 phòng điều trị (mọi ca)
ALTER TABLE ca_lam_viec
    ADD CONSTRAINT ex_ca_lam_viec_phong
    EXCLUDE USING gist (
        phong_dieu_tri_id WITH =,
        tsrange(ngay + gio_bat_dau, ngay + gio_ket_thuc) WITH &&
    );

-- 3. Chống chồng giờ lịch hẹn trong cùng ca (chỉ lịch hẹn còn hiệu lực: ngay_huy IS NULL)
ALTER TABLE lich_hen
    ADD CONSTRAINT ex_lich_hen_trung_gio
    EXCLUDE USING gist (
        ca_lam_viec_id WITH =,
        tsrange(ngay_hen + gio_hen, ngay_hen + gio_ket_thuc_du_kien) WITH &&
    ) WHERE (ngay_huy IS NULL);
