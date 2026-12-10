-- pgbench: GỌI STORED PROCEDURE (1 vòng gọi chính)
-- BEGIN/ROLLBACK để dữ liệu không đổi sau mỗi lần chạy -> đo lặp lại được
\set n random(90001, 100000)
BEGIN;
CALL sp_hoan_tat_thanh_toan(md5('HD' || :n)::uuid, md5('NV1')::uuid, 'chuyen_khoan', 500000);
ROLLBACK;
