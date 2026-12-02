# Bổ sung cho Lab 4

`scripts/profile.py` kiểm sáu chiều trên file chuyến đi (và thanh toán) bằng Python, chỉ dùng thư viện chuẩn.

Ở chặng 2 của Lab 4, chép thư mục `scripts/` vào trong thư mục `caseco-dq-profile/` của nhóm, rồi thêm vào bước 2 của SKILL.md:

    Nếu có file CSV, chạy `python3 scripts/profile.py <chuyen_di.csv> --thanh-toan <thanh_toan.csv> --ngay-trich "2026-11-30 06:00"`, đừng đếm bằng mắt.

So kết quả trước và sau khi có script: số lỗi bắt được, số báo động giả, và kết quả có giống nhau giữa hai lần chạy không.
