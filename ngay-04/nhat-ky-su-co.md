# Nhật ký sự cố chất lượng dữ liệu

Bản nháp do Codex kiểm tra dữ liệu và SQL để nhóm review. Mục dưới đây là kết quả kiểm tra trực tiếp, chưa được tính là lượt chạy skill incident trong Lab 4. Mức độ và biện pháp xử lý là đề xuất chờ nhóm duyệt. Chưa xác định đây là sự cố nặng nhất của toàn bộ tuần 48.

### DQ-1 · Đơn vị nghìn đồng bị cộng trực tiếp vào doanh thu VND

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | `DQ-R08` (`thanh_toan.don_vi` phải là `VND`, hành động chặn, mức 1, SLA 2 giờ) và `DQ-R09` (miền số tiền thanh toán). |
| Phát hiện lúc, bởi | 2026-12-03 09:50:14 +07:00, Codex đối chiếu CSV bản sao phòng thử và chạy SQL gốc trong SQLite in-memory. |
| Mức độ | 2 (đề xuất chờ nhóm duyệt) vì đã xác định được 15 dòng thanh toán và đường truyền vào doanh thu. Nếu có bằng chứng quyết định doanh thu đã dùng số sai hoặc không khoanh được phạm vi sử dụng, đánh giá lại mức 1. |
| Owner | Trưởng khối Tài chính |
| SLA | 8 giờ khoanh vùng nếu nhóm duyệt mức 2, tính từ lúc phát hiện. Đây là SLA cam kết, chưa có bằng chứng đã thực hiện xử lý hoặc hoàn tất trong hạn. |
| Ảnh hưởng | doanh_thu_theo_kenh.doanh_thu_vnd bị cộng số tiền khác đơn vị. Giám đốc Kinh doanh dùng dashboard theo mô tả bước 3. Chưa có log để biết dashboard hay quyết định thực tế nào đã sử dụng dữ liệu. |
| Trạng thái | mới, đã xác định phạm vi dữ liệu, chờ nhóm duyệt và xác nhận nguyên nhân tại nguồn |

**Dữ kiện:** D1–D6 dưới đây là quan sát CSV, SQL và đối chiếu vai trò đã xác nhận.

- D1. du-lieu/thanh_toan_tuan48.csv có 322 dòng dữ liệu, gồm 307 dòng don_vi=VND và 15 dòng don_vi=nghin_VND. Tổng so_tien của 15 dòng là 1512. Số dòng đếm từ 1 sau header.
- D2. Ví dụ dòng thanh toán 10 có thanh_toan_id=TT480010, chuyen_id=CX48011, so_tien=160, don_vi=nghin_VND và trang_thai=thanh_cong. Dòng chuyến đi 11 cùng chuyen_id có gia_cuoc_vnd=160000 và trang_thai=hoan_thanh.
- D3. du-lieu/sql/02_stg_thanh_toan.sql chỉ lọc trang_thai='thanh_cong', giữ nguyên so_tien và don_vi. Không có bước đổi đơn vị trong file này.
- D4. du-lieu/sql/03_doanh_thu_theo_kenh.sql LEFT JOIN theo chuyen_id rồi SUM(t.so_tien), không kiểm tra hoặc quy đổi don_vi. Cả 15 dòng nghìn đồng đều tham gia kết quả JOIN của báo cáo, tổng giá trị được cộng là 1512.
- D5. Chạy bốn file SQL gốc trong SQLite in-memory cho tổng doanh thu 28.920.512. Kịch bản chỉ thay biểu thức tổng bằng SUM(CASE WHEN t.don_vi='nghin_VND' THEN t.so_tien*1000 ELSE t.so_tien END) trên cùng phép JOIN cho 30.431.000. Chênh lệch do riêng giả định quy đổi này là 1.510.488 đồng. Đây là đo độ nhạy theo đơn vị được ghi trong CSV, chưa phải tổng doanh thu sạch đã xác nhận toàn bộ lỗi.
- D6. Catalog DAY03 và bảng owners.md DAY04 xác nhận Trưởng khối Tài chính là owner thanh_toan, Steward dữ liệu doanh thu là steward, Trưởng Data Engineering là custodian. RACI DAY02 giao Chủ tịch Hội đồng dữ liệu ký thay đổi đơn vị tiền hoặc cách tổng hợp doanh thu.

**5 lần vì sao**

1. Vì sao tổng doanh thu bị ảnh hưởng bởi đơn vị? Vì báo cáo cộng trực tiếp cả giá trị nghìn đồng với giá trị VND trong cùng biểu thức tổng (D1, D4, D5).
2. Vì sao số tiền nghìn đồng tới được bước tổng? Vì các dòng có trạng thái thành công được giữ lại và staging chép nguyên số tiền cùng đơn vị (D2, D3, D4).
3. Vì sao bước tổng không xử lý khác biệt đơn vị? Trong SQL gốc, biểu thức SUM chỉ dùng so_tien, không sử dụng don_vi để lọc hoặc quy đổi (D4). Đây là cơ chế lỗi đã quan sát được.
4. Vì sao kiểm soát trước tổng hợp chưa chặn khác biệt này? Chưa xác định. D3–D4 chứng minh SQL đang thiếu kiểm tra, chưa đủ để kết luận về lịch sử duyệt hợp đồng hoặc cơ chế kiểm tra ở hệ thống nguồn. Cần hỏi thêm log kiểm tra chất lượng, phiên bản hợp đồng và biên bản duyệt thay đổi (D6).
5. Vì sao nguồn sinh dữ liệu nhiều đơn vị? Chưa xác định. D1–D2 chỉ chứng minh giá trị xuất hiện trong file. Cần hỏi thêm cấu hình export, release và log chuyển đổi đơn vị của hệ thống thanh toán.

**Nguyên nhân gốc:** chưa xác nhận nguyên nhân tại hệ thống nguồn. Cơ chế trực tiếp đã xác nhận là khác biệt đơn vị được giữ qua staging và cộng trực tiếp vào doanh thu (D3–D5).

**Nhánh xương cá:** hệ thống cho cơ chế tổng hợp không xử lý đơn vị, dữ liệu đầu vào cho hỗn hợp đơn vị. Đây là phân loại cơ chế đã quan sát, chưa kết luận lỗi con người hoặc quy trình duyệt.

**Sửa ở nguồn:** đề xuất bên thanh toán xuất một đơn vị đã thỏa thuận, lưu phiên bản schema và log kiểm tra đơn vị. Nếu cần đổi đơn vị, báo trước 14 ngày và xin Chủ tịch Hội đồng dữ liệu ký duyệt phần liên khối. Trưởng khối Tài chính duyệt cách ly hoặc chặn nguồn, Trưởng Data Engineering thực thi. Chỉ quy đổi khi bên nguồn xác nhận nghĩa của don_vi và có kiểm thử đối soát sau sửa.

**Quy tắc mới:** đề xuất kiểm đơn vị có trong hợp đồng trước SUM và đối chiếu số tiền đã cùng đơn vị với chứng từ hoặc giá cước theo ngoại lệ đã duyệt. Mã luật, ngưỡng và hành động theo thẻ do thành viên 2 hoàn thiện.

**Cần hỏi thêm:** bên thanh toán xác nhận nghĩa chính xác của nghin_VND, phiên bản export và thời điểm đổi đơn vị. Steward dữ liệu doanh thu cung cấp log kiểm tra, danh sách báo cáo đã dùng dữ liệu và kết quả đối soát chứng từ. Trưởng khối Tài chính duyệt mức độ, phạm vi cách ly và kế hoạch kiểm tra sau sửa. Trước khi đóng phải có kết quả tái chạy, đối soát và xác nhận của owner.

## Tái kiểm các con số của DQ-1

Chạy từ gốc repo DAY04. Đoạn này dùng bộ nạp và pipeline có sẵn, chỉ tạo SQLite in-memory.

```python
from pathlib import Path
from labkit import dulieu

root = Path.cwd()
conn = dulieu.load_db(root / dulieu.CHUYEN_DI, root / dulieu.THANH_TOAN)
dulieu.run_pipeline(conn, root / dulieu.PIPELINE_DIR)
print(conn.execute("SELECT COUNT(*), SUM(so_tien) FROM thanh_toan WHERE don_vi='nghin_VND'").fetchone())
print(conn.execute("SELECT COUNT(*), SUM(t.so_tien) FROM stg_chuyen_di c JOIN stg_thanh_toan t ON t.chuyen_id=c.chuyen_id WHERE t.don_vi='nghin_VND'").fetchone())
print(conn.execute("SELECT SUM(doanh_thu_vnd) FROM doanh_thu_theo_kenh").fetchone())
print(conn.execute("SELECT SUM(CASE WHEN t.don_vi='nghin_VND' THEN t.so_tien*1000 ELSE t.so_tien END) FROM stg_chuyen_di c LEFT JOIN stg_thanh_toan t ON t.chuyen_id=c.chuyen_id").fetchone())
conn.close()
```

Kết quả kiểm tra lần lượt là (15, 1512), (15, 1512), (28920512,) và (30431000,). Chênh lệch 30431000 - 28920512 = 1510488 chỉ đo tác động của giả định quy đổi đơn vị được ghi trong CSV.
