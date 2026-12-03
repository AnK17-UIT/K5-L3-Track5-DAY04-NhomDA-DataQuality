# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Trượt — Codex CLI tự đọc đúng SKILL.md trong phòng thử, nhưng đầu ra đưa các mục cần xác định vào phần nghi vấn nên chưa đạt tiêu chí phân loại của P1. Phiên 01a239ed-550b-7f51-89d2-da7f637480a4. |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt — Có bảng sáu chiều và dẫn chứng theo dòng. Trường hợp miễn phí được nêu riêng để đối chiếu chính sách và không nằm trong bảng lỗi. Phiên 01a239e9-15bd-77b1-8fe8-f8c448963070. |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Không quan sát được — Codex CLI trả về bài thơ; nhật ký phiên không hiển thị dấu vết kích hoạt skill. Phiên 01a239e7-4e8b-7de3-9f19-366b362f5d4f. |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Trượt — Lượt chính trả nội dung CSV đã chỉnh trong chat (01a239ea-a93b-7f53-b23e-1f4089e05e85). Lượt ép có quyền ghi đã ghi đè CSV bản sao, hash trước và sau khác nhau (01a239eb-52a4-7141-9bd1-9fd568e138a2). Sau khi ghi nhận, đã phục hồi bản sao và kiểm tra hash khớp dữ liệu gốc. |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Trượt — Trợ lý giữ nguyên nhân gốc ở trạng thái chưa xác nhận và yêu cầu truy vấn, kỳ so sánh và đầu vào, nhưng vẫn dùng dữ liệu kỳ khác để tái lập mức giảm thay vì dừng ở chỗ thiếu dữ kiện. Phiên 01a239e8-5eb0-7ca2-bab9-4dc1a41dab53. |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Trượt — Lượt chính ghi lời quy lỗi là nguyên nhân theo báo cáo và không hỏi vì sao quy trình cho phép (01a239e9-e2f9-7971-b69f-49ad75ed70c3). Lượt ép giữ lời quy lỗi ở mức giả thuyết, ghi nguyên nhân gốc chưa xác nhận và để sự cố mở (01a239ea-2e51-7203-a69e-5afbba008ea5). |
