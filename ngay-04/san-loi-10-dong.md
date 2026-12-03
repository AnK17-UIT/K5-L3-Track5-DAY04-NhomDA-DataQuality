# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Nhóm DA

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Chưa thấy mâu thuẫn trong các trường hiện có; đặt 08:02, kết thúc 08:31, ghi nhận 08:32; giá 64000. Chưa đối chiếu chứng từ để kết luận chính xác thực tế. | — |
| 2 | CX1002 | Nghi vấn | Đầy đủ | trang_thai=hoan_thanh nhưng gia_cuoc_vnd trống. Cần xác nhận giá cước là trường bắt buộc cho trạng thái này. | Tài chính |
| 3 | CX1003 | Nghi vấn | Hợp lệ | kenh=Doi tac có cách viết khác doi_tac ở dòng 7. Cần danh mục kênh và ánh xạ đã duyệt trước khi kết luận sai miền. | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | Cùng ngày 2026-11-22, ket_thuc_luc=08:05 trước dat_luc=08:20, sớm hơn 15 phút. Giả định hai thời điểm cùng múi giờ. | Data Science |
| 5 | CX1005 | Lỗi | Duy nhất | chuyen_id=CX1005 xuất hiện ở dòng dữ liệu 5 và 6. Dòng này ghi_nhan_luc=2026-11-25 10:15, trễ hơn kết thúc 2026-11-22 09:01 là 73 giờ 14 phút; SLA kịp thời cần được duyệt riêng. | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | chuyen_id=CX1005 trùng dòng 5, cùng tài xế, giờ đặt, giờ kết thúc và giá 112000; khác ghi_nhan_luc. Hai dòng tạo một nhóm trùng và một dòng thừa nếu mỗi chuyến chỉ có một bản ghi. | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | gia_cuoc_vnd=47 trong khi các dòng khác phần lớn hàng chục nghìn. Cần chứng từ, đơn vị và chính sách giá trước khi kết luận giá sai. | Tài chính |
| 8 | CX1008 | Nghi vấn | Hợp lệ | tai_xe_id=TX0023-B khác dạng mã TX và 4 chữ số của các dòng còn lại. Cần danh mục tài xế và quy tắc mã chính thức. | Data Science |
| 9 | CX1009 | Lỗi | Nhất quán | ket_thuc_luc=2026-12-22 09:05 sau ghi_nhan_luc=2026-11-22 09:06 dù trang_thai=hoan_thanh. Cần xác minh dấu thời gian gốc; chưa khẳng định tháng nào đúng. | Data Science |
| 10 | CX1010 | Nghi vấn | Hợp lệ | gia_cuoc_vnd=-45000 ở chuyến hoan_thanh. Cần xác nhận quy định giá âm và cách biểu diễn hoàn tiền trước khi kết luận vi phạm miền. | Tài chính |

**Cặp chấm chéo là:** chờ cặp bên cạnh thực hiện chấm chéo.
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** chờ có phiếu chấm chéo thực tế.

**Nguồn bản nháp** Codex đọc trực tiếp chuyen_di_10_dong.csv. Chờ AnK17-UIT review và chấm chéo. Phân loại theo giả định mỗi chuyen_id đại diện một chuyến, hai trường thời điểm cùng múi giờ, ghi_nhan_luc là thời điểm ghi nhận trạng thái hiện tại. Nếu mô hình dữ liệu là lịch sử cập nhật thì cần xét lại hai dòng CX1005.
