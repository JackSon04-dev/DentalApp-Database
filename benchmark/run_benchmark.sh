#!/usr/bin/env bash
# Chạy 4 kịch bản: {có index, không index} x {stored procedure, gọi riêng lẻ}
# Biến môi trường: PGHOST PGPORT PGUSER PGPASSWORD PGDATABASE
#                  DURATION (giây, mặc định 30) CLIENTS (mặc định 1) DELAY_MS (mặc định 0)
set -e
cd /bench
mkdir -p ket_qua
DURATION=${DURATION:-30}
CLIENTS=${CLIENTS:-1}
DELAY_MS=${DELAY_MS:-0}

if [ "$DELAY_MS" != "0" ]; then
  echo ">> Giả lập độ trễ mạng ${DELAY_MS}ms mỗi chiều"
  apt-get update -qq >/dev/null && apt-get install -y -qq iproute2 >/dev/null
  tc qdisc add dev eth0 root netem delay ${DELAY_MS}ms
fi

run() {
  echo ""
  echo "================ $1 ================"
  pgbench -n -c "$CLIENTS" -j "$CLIENTS" -T "$DURATION" -r -f "$2" | tee "ket_qua/$3.txt" \
    | grep -E "number of transactions actually processed|latency average|^tps"
}

psql -q -f tao_index.sql
run "1. CO INDEX   + STORED PROCEDURE" bench_sp.sql       1_index_sp
run "2. CO INDEX   + GOI RIENG LE"     bench_rieng_le.sql 2_index_rieng_le

psql -q -f xoa_index.sql
run "3. KHONG INDEX + STORED PROCEDURE" bench_sp.sql       3_khong_index_sp
run "4. KHONG INDEX + GOI RIENG LE"     bench_rieng_le.sql 4_khong_index_rieng_le

psql -q -f tao_index.sql
echo ""
echo "Xong. Chi tiết từng câu lệnh (-r) nằm trong thư mục ket_qua/"
