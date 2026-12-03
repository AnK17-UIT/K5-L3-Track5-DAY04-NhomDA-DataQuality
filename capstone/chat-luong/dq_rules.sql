-- Quy tắc chất lượng chạy được · CaseCo · Nhóm DA
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Chính xác | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd IS NOT NULL
  AND gia_cuoc_vnd >= 0
  AND COALESCE(TRIM(ma_khuyen_mai), '') != 'FREE100'
  AND (gia_cuoc_vnd < 5000 OR gia_cuoc_vnd > 5000000);

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai IS NULL
   OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE (trang_thai = 'hoan_thanh' AND (ket_thuc_luc IS NULL OR TRIM(ket_thuc_luc) = ''))
   OR (trang_thai = 'huy' AND gia_cuoc_vnd IS NOT NULL AND gia_cuoc_vnd > 0);

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE tai_xe_id IS NOT NULL
  AND TRIM(tai_xe_id) != ''
  AND NOT (tai_xe_id GLOB 'TX[0-9][0-9][0-9][0-9]');

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*)
FROM chuyen_di
WHERE kenh IS NULL
   OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*)
FROM thanh_toan
WHERE don_vi IS NULL
   OR don_vi != 'VND';

-- DQ-R09 | Hợp lệ | thanh_toan.so_tien
SELECT COUNT(*)
FROM thanh_toan
WHERE trang_thai = 'thanh_cong'
  AND (so_tien IS NULL
       OR so_tien < 0
       OR (don_vi = 'VND' AND so_tien > 0 AND so_tien < 5000));

-- DQ-R10 | Nhất quán | thanh_toan.so_tien
SELECT COUNT(*)
FROM thanh_toan AS t
JOIN chuyen_di AS c ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong'
  AND t.don_vi = 'VND'
  AND c.trang_thai = 'hoan_thanh'
  AND c.gia_cuoc_vnd IS NOT NULL
  AND c.gia_cuoc_vnd >= 5000
  AND t.so_tien != c.gia_cuoc_vnd;

-- DQ-R11 | Duy nhất | chuyen_di.chuyen_id
SELECT COALESCE(SUM(n - 1), 0)
FROM (
  SELECT COUNT(*) AS n
  FROM chuyen_di
  GROUP BY chuyen_id
  HAVING COUNT(*) > 1
);

-- DQ-R12 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE ghi_nhan_luc IS NULL
   OR TRIM(ghi_nhan_luc) = ''
   OR ghi_nhan_luc > :ngay_trich
   OR (COALESCE(ket_thuc_luc, dat_luc) <= :ngay_trich
       AND (julianday(ghi_nhan_luc) - julianday(COALESCE(ket_thuc_luc, dat_luc))) * 24 > 2);

-- DQ-R13 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE gia_cuoc_vnd IS NOT NULL
  AND gia_cuoc_vnd < 0;

-- DQ-R14 | Nhất quán | chuyen_di.ket_thuc_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL
  AND TRIM(ket_thuc_luc) != ''
  AND (ket_thuc_luc < dat_luc OR ket_thuc_luc > :ngay_trich);
