-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG TÀI KHOẢN (Level 0)
-- Gồm: 1 Admin, 5 Bác sĩ, 2 Lễ tân, 4 Bệnh nhân
-- Mật khẩu mặc định: Password123@
-- ============================================================================

INSERT INTO tai_khoan (username, password_hash, google_id, loai_tai_khoan, trang_thai)
VALUES
    -- 1. Quản trị viên (Admin)
    ('admin_system', '/Z6PZkZ3H0S2', NULL, 'admin', 'hoat_dong'),

    -- 2. 5 Bác sĩ nha khoa
    ('bs_quang',    '/Z6PZkZ3H0S2', NULL, 'nha_si', 'hoat_dong'),
    ('bs_nam',      '/Z6PZkZ3H0S2', NULL, 'nha_si', 'hoat_dong'),
    ('bs_lan',      '/Z6PZkZ3H0S2', NULL, 'nha_si', 'hoat_dong'),
    ('bs_tuananh',  '/Z6PZkZ3H0S2', NULL, 'nha_si', 'hoat_dong'),
    ('bs_haidang',  '/Z6PZkZ3H0S2', NULL, 'nha_si', 'hoat_dong'),

    -- 3. 2 Nhân viên lễ tân kiêm thu ngân
    ('letan_lan',   '/Z6PZkZ3H0S2', NULL, 'nhan_vien', 'hoat_dong'),
    ('letan_hoa',   '/Z6PZkZ3H0S2', NULL, 'nhan_vien', 'hoat_dong'),

    -- 4. 4 Bệnh nhân cho 4 kịch bản điều trị
    ('bn_nguyenan', '/Z6PZkZ3H0S2', NULL, 'benh_nhan', 'hoat_dong'),
    ('bn_lethibich', '/Z6PZkZ3H0S2', NULL, 'benh_nhan', 'hoat_dong'),
    ('bn_trancuong', '/Z6PZkZ3H0S2', NULL, 'benh_nhan', 'hoat_dong'),
    ('bn_hoangdung', '/Z6PZkZ3H0S2', NULL, 'benh_nhan', 'hoat_dong')
ON CONFLICT (username) DO NOTHING;
