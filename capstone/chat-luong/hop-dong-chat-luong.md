# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán

Bản nháp do Codex tạo, chờ hai thành viên và các bên nghiệp vụ duyệt. Kiểu dữ liệu căn cứ handout 10 và bộ nạp lab. Danh mục trạng thái, kênh và điều kiện tài xế được đối chiếu hợp đồng chuyến đi DAY03. Các điều kiện tiền và ngoại lệ còn ghi đề xuất cần được thống nhất với bộ luật DAY04. Các mã quy tắc sẽ được thành viên 2 bổ sung sau khi chốt bộ thẻ.

**Bên cung cấp:** gồm hệ thống ứng dụng chuyến đi và hệ thống thanh toán của CaseCo.

**Bên sử dụng:** gồm Data Engineering vận hành pipeline, Giám đốc Kinh doanh dùng báo cáo doanh thu và nhóm Khoa học dữ liệu tính đặc trưng tài xế.

**Owner hợp đồng (chức danh):** Chủ tịch Hội đồng dữ liệu, đồng thời là owner chương trình chất lượng dữ liệu đã được nhóm xác nhận cho DAY04, ký duyệt phần liên khối và thay đổi đơn vị tiền. Trưởng khối Vận hành chịu trách nhiệm nguồn chuyen_di, Trưởng khối Tài chính chịu trách nhiệm nguồn thanh_toan. Steward và custodian theo bảng owners.md đã được nhóm xác nhận.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER, có thể NULL trong đầu vào | Đồng Việt Nam (VND) | Đề xuất không âm với chuyến hoàn thành; giá 0 được xét theo chính sách miễn phí đã xác nhận; nhóm duyệt điều kiện bắt buộc và trần giá | Chờ mã thẻ giá cước từ thành viên 2 | accuracy, completeness, conformity, consistency |
| chuyen_di.trang_thai | TEXT | Mã trạng thái phân biệt chính xác ký tự | Bắt buộc, chỉ nhận hoan_thanh hoặc huy theo hợp đồng DAY03. Thêm trạng thái mới phải qua quy trình thay đổi | Chờ mã thẻ trạng thái từ thành viên 2 | completeness, conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | Đề xuất TX và 4 chữ số, chờ đối chiếu danh mục tài xế | Mã tồn tại trong danh mục tài xế đã duyệt. Được trống khi chuyến hủy trước khi có tài xế nhận theo DAY03. Phối hợp Trưởng nhóm Quản lý tài xế khi đối chiếu danh mục | Chờ mã thẻ tài xế từ thành viên 2 | completeness, conformity, consistency |
| chuyen_di.kenh | TEXT | Mã kênh thống nhất cách viết | Bắt buộc, chỉ nhận ung_dung, doi_tac hoặc doanh_nghiep theo hợp đồng DAY03. Ánh xạ tên cũ phải được duyệt | Chờ mã thẻ kênh từ thành viên 2 | completeness, conformity, consistency |
| thanh_toan.so_tien | INTEGER, có thể NULL trong đầu vào | Đồng Việt Nam sau khi xác nhận don_vi | Quy định dấu và đối chiếu giá cước phải xét thanh toán nhiều lần, hoàn tiền và khuyến mãi; chờ nhóm duyệt | Chờ mã thẻ số tiền từ thành viên 2 | accuracy, completeness, conformity, consistency |
| thanh_toan.don_vi | TEXT | Mã đơn vị tiền, đề xuất VND | Đề xuất chỉ nhận VND cho luồng cộng tiền hiện tại; mọi đơn vị khác cần được xác minh và quy đổi trước bước 3 | Chờ mã thẻ đơn vị từ thành viên 2 | completeness, conformity, consistency |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14

Thông báo trước 14 ngày qua #data-contracts và email tới các bên dùng theo hợp đồng DAY03 và xác nhận của nhóm cho hai nguồn DAY04. Thông báo kèm thời điểm hiệu lực, phiên bản schema, ánh xạ đơn vị và dữ liệu mẫu để thử lại các luật và các cột hạ nguồn.

**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Vận hành quyết định với nguồn chuyen_di, Trưởng khối Tài chính quyết định với nguồn thanh_toan. Thay đổi đơn vị tiền hoặc ảnh hưởng liên khối do Chủ tịch Hội đồng dữ liệu ký duyệt. Trưởng Data Engineering thực thi quyết định, ghi thời điểm và phạm vi chặn. Đề xuất cách ly dòng xác định được phạm vi sai, hoặc tạm dừng phát hành đầu ra khi chưa khoanh vùng được ảnh hưởng tiền bạc và tài xế. SLA khoanh vùng đã chốt là mức 1 trong 2 giờ, mức 2 trong 8 giờ, mức 3 trong 24 giờ từ lúc phát hiện. Đồng bộ hành động và số giờ theo mức với sla.csv khi hoàn thiện bộ luật.

**dbt contract có bắt được đổi đơn vị không:** Model contract kiểm tên và kiểu cột khi build. Số tiền 74000 đồng đổi thành 74 nghìn đồng vẫn là số nguyên nên có thể qua kiểm kiểu. Cam kết đơn vị ở so_tien và don_vi, luật kiểm miền don_vi cùng đối chiếu nghiệp vụ mới cung cấp kiểm tra cho thay đổi này. Cần chạy lại trên tuần khác và dữ liệu sạch để kiểm tra báo động giả.

## Bàn giao cho thành viên 2

Điền mã quy tắc thực tế cho cả sáu cột. Giữ owner giống nguyên văn owners.md, thẻ, SLA và charter. Danh mục trạng thái và kênh, điều kiện thiếu tài xế, owner, quyền chặn, thời hạn 14 ngày và SLA 2/8/24 giờ đã có căn cứ xác nhận. Còn cần chốt định dạng mã tài xế và ngoại lệ miễn phí hoặc hoàn tiền. Hợp đồng DAY03 có ngưỡng giá 10.000–5.000.000 đồng cho ít nhất 99,9% chuyến hoàn thành và mức đầy đủ giá 99,5%. Thành viên 2 cần đối chiếu ngưỡng này với ngoại lệ miễn phí của DAY04 trước khi đưa vào thẻ và SQL.
