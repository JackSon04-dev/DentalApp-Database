-- ============================================================================
-- DỮ LIỆU MẪU: BẢNG CA LÀM VIỆC (Level 2)
-- Lịch trực 15 ngày (28/09/2026 - 12/10/2026) cho 5 nha sĩ tại 3 phòng khám
-- Quy chuẩn: 2 ca/ngày (Sáng: 08:00 - 12:00, Chiều: 13:30 - 17:30)
-- Bố trí: Mở rộng 1 tuần quá khứ từ 28/09 để liên kết đầy đủ các giai đoạn phác đồ
-- Xoay tua đều giữa 5 nha sĩ, đảm bảo không trùng giờ & không trùng phòng (GIST EXCLUDE)
-- Phụ thuộc: nha_si, phong_dieu_tri
-- ============================================================================

INSERT INTO ca_lam_viec (nha_si_id, phong_dieu_tri_id, ngay, gio_bat_dau, gio_ket_thuc, trang_thai)
VALUES
    -- Ngày 1: 2026-09-28
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-09-28', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-09-28', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-09-28', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-09-28', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-09-28', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-09-28', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 2: 2026-09-29
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-09-29', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-09-29', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-09-29', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-09-29', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-09-29', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-09-29', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 3: 2026-09-30
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-09-30', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-09-30', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-09-30', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-09-30', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-09-30', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-09-30', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 4: 2026-10-01
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-01', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-01', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-01', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-01', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-01', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-01', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 5: 2026-10-02
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-02', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-02', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-02', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-02', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-02', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-02', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 6: 2026-10-03
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-03', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-03', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-03', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-03', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-03', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-03', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 7: 2026-10-04
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-04', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-04', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-04', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-04', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-04', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-04', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 8: 2026-10-05
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-05', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-05', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-05', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-05', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-05', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-05', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 9: 2026-10-06
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-06', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-06', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-06', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-06', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-06', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-06', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 10: 2026-10-07
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-07', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-07', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-07', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-07', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-07', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-07', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 11: 2026-10-08
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-08', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-08', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-08', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-08', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-08', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-08', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 12: 2026-10-09
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-09', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-09', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-09', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-09', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-09', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-09', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 13: 2026-10-10
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-10', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-10', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-10', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-10', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-10', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-10', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 14: 2026-10-11
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-11', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-11', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-11', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-11', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-11', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-11', '13:30:00', '17:30:00', 'trong'),
    -- Ngày 15: 2026-10-12
    -- Ca sáng (08:00 - 12:00)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-12', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS001'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-12', '08:00:00', '12:00:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS002'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-12', '08:00:00', '12:00:00', 'trong'),
    -- Ca chiều (13:30 - 17:30)
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS003'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P101'), '2026-10-12', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS004'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P102'), '2026-10-12', '13:30:00', '17:30:00', 'trong'),
    ((SELECT id FROM nha_si WHERE ma_nha_si = 'NS005'), (SELECT id FROM phong_dieu_tri WHERE ma_phong = 'P201'), '2026-10-12', '13:30:00', '17:30:00', 'trong');
