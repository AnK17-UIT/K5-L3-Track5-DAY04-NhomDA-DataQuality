# TEAM · Track 5 · Day 04

- **Tên nhóm:** Nhóm DA
- **Lớp:** K5-L3-Track5
- **Nhóm red-team của chúng tôi trong Lab 4 (nhóm bên cạnh):** Nhóm nội bộ rà soát chéo theo bộ thẻ red-team

## Thành viên

Điền một dòng cho mỗi thành viên. Cột "Phần việc trước Ngày 5" chia bốn mảng: quy tắc SQL, SLA, lineage cột, hợp đồng và charter.

| STT | Tên GitHub | Họ và tên (bản riêng) | MSSV (bản riêng) | Phần việc trước Ngày 5 |
|---:|---|---|---|---|
| 1 | AnK17-UIT | | | Hồ sơ dữ liệu và sự cố; lineage cột; hợp đồng chất lượng; charter và bảng trưởng thành; tích hợp và tự kiểm |
| 2 | NguyenQuangDunghe161764 | | | Skill quy tắc; thẻ CDE; quy tắc SQL và SLA; ghi bằng chứng kiểm thử profile, incident và Lab 4 |

## Vai trong ba chu trình và Lab 4

Vai đổi sau mỗi chu trình: **Người gõ** (gõ SKILL.md và nạp bản mới), **Người đọc slide** (đọc to yêu cầu, giữ giờ), **Người thử** (chạy câu lệnh kiểm thử trong cuộc trò chuyện mới, ghi kết quả và bằng chứng vào `capstone/skills/kiem-thu.md`).

| Phần | Người gõ | Người đọc slide | Người thử |
|---|---|---|---|
| Chu trình 1 · skill hồ sơ | AnK17-UIT | NguyenQuangDunghe161764 | NguyenQuangDunghe161764 |
| Chu trình 2 · skill quy tắc | NguyenQuangDunghe161764 | AnK17-UIT | AnK17-UIT |
| Chu trình 3 · skill sự cố | AnK17-UIT | NguyenQuangDunghe161764 | NguyenQuangDunghe161764 |
| Lab 4 · skill-off | AnK17-UIT | NguyenQuangDunghe161764 | NguyenQuangDunghe161764 |

Nhóm hai người nên người đọc yêu cầu kiêm người thử trong mỗi chu trình. Cả hai cùng duyệt owner, ngưỡng, mức sự cố và SLA trước khi ghi vào bài nộp.

## INDIVIDUAL

Mỗi bạn sao chép mục dưới đây và ghi một việc cụ thể mình đã làm cùng một điều mình học được. Bài viết cá nhân nộp riêng trên LMS.

### @AnK17-UIT

- **Phần tôi đã đóng góp:** Xây dựng và tinh chỉnh `caseco-dq-profile` và `caseco-dq-incident`, phân tích 53 cạnh lineage cột, soạn hợp đồng chất lượng 6 cột, charter mục chất lượng dữ liệu, bảng mức trưởng thành, nhật ký sự cố `DQ-1`, hoàn thiện 14 thẻ quy tắc/SQL/SLA và chạy kiểm thử R1–R4, P1, P4, I1–I3, Chặng 4 Lab 4.
- **Điều tôi học được:** Kiểm kiểu dữ liệu (`INTEGER`) không bắt được lỗi đổi đơn vị tiền (`74000` VND vs `74` nghìn VND); kết hợp script Python cho phần đếm định lượng với `SKILL.md` khóa chặt ranh giới nghiệp vụ giúp kết quả ổn định và tránh báo động giả (`FREE100`).

### @NguyenQuangDunghe161764

- **Phần tôi đã đóng góp:** Hoàn thiện skill `caseco-dq-rule`, cập nhật `references/vi-du.md`, chạy kiểm thử P1–P4 và I2–I3 trong phòng thử độc lập, thực hiện các lượt chạy Chặng 1–2 Lab 4 trên Codex CLI và rà soát đối chiếu kết quả.
- **Điều tôi học được:** Thử skill bằng các prompt ép buộc (ép tự sửa file, ép gán owner cho Data Engineering, ép đổ lỗi cá nhân) giúp phát hiện lỗ hổng mà chỉ đọc `SKILL.md` bằng mắt không thấy được.

Fork của bài lab hiển thị công khai. Dùng tên GitHub và để trống hai cột họ tên, MSSV trong bản đẩy lên fork. Nếu lớp cần các thông tin này, điền vào bản riêng và gửi qua kênh do giảng viên chỉ định.

## Bàn giao đầu kỳ cho thành viên 2

AnK17-UIT phụ trách phần thành viên 1. NguyenQuangDunghe161764 triển khai bộ luật và SLA theo các quyết định nhóm đã xác nhận bên dưới.

| Nội dung | Quyết định đã xác nhận | Nơi tra |
|---|---|---|
| Owner giá cước, trạng thái, tài xế trong chuyến đi, kênh | Trưởng khối Vận hành | capstone/skills/caseco-dq-rule/references/owners.md |
| Owner số tiền và đơn vị thanh toán | Trưởng khối Tài chính | Cùng bảng owners.md |
| Danh mục tài xế gốc | Trưởng nhóm Quản lý tài xế, phối hợp khi đối chiếu mã | Cùng bảng owners.md |
| Owner chương trình chất lượng | Chủ tịch Hội đồng dữ liệu | capstone/van-hanh/charter-v0.md |
| SLA khoanh vùng | Mức 1 là 2 giờ, mức 2 là 8 giờ, mức 3 là 24 giờ, tính từ lúc phát hiện | Skill caseco-dq-incident |
| Thay đổi kiểu hoặc đơn vị | Báo trước 14 ngày qua #data-contracts và email tới bên dùng | capstone/chat-luong/hop-dong-chat-luong.md |
| Quyền chặn theo nguồn | Trưởng khối Vận hành với chuyen_di, Trưởng khối Tài chính với thanh_toan | Hợp đồng chất lượng |
| Thay đổi đơn vị tiền hoặc ảnh hưởng liên khối | Chủ tịch Hội đồng dữ liệu ký duyệt, Trưởng Data Engineering thực thi | RACI DAY02 và xác nhận nhóm |
| Danh mục trạng thái, kênh | hoan_thanh/huy và ung_dung/doi_tac/doanh_nghiep | Hợp đồng chuyến đi DAY03 |
| Ngoại lệ thiếu tài xế | Hủy trước khi có tài xế nhận được phép thiếu tai_xe_id | Hợp đồng chuyến đi DAY03 |

Thành viên 2 cần hoàn thiện skill rule và bộ thẻ, tối thiểu 6 thẻ cuối DAY04 và 12 thẻ phủ sáu chiều trước DAY05. Mỗi thẻ có một SELECT trả số vi phạm và một dòng SLA cùng mã. Cần có luật đối chiếu hai bảng, hành động chặn hoặc cách ly, và hành động cảnh báo. Gửi lại bảng mã luật, CDE, chiều, ngưỡng, owner, hành động và mức sự cố để thành viên 1 gắn vào hợp đồng, lineage, charter và nhật ký.

Chỗ cần xử lý trước khi viết luật gồm các điểm sau.

- references/vi-du.md của skill rule còn ví dụ gán giá cước cho Trưởng khối Tài chính, khác bảng owners.md đã xác nhận. Sửa ví dụ thuộc phần thành viên 2 để skill dùng đúng owner Trưởng khối Vận hành.
- Ngưỡng giá DAY03 là 10.000–5.000.000 đồng với ít nhất 99,9% chuyến hoàn thành. DAY04 có ngoại lệ miễn phí cần xét trước khi đánh lỗi. Nhóm cần duyệt phạm vi áp dụng, ngưỡng và ngoại lệ cho từng luật.
- Độ trễ ETL DAY03 và SLA khoanh vùng sự cố là hai phép đo riêng. Không lấy SLA 2 giờ mức 1 làm ngưỡng độ trễ ghi nhận dữ liệu.
- Bước 4 đọc bảng chuyen_di gốc, nên luật bảo vệ mô hình phải chạy trên nguồn trước bước 4.
- Nhật ký DQ-1 có bằng chứng khác đơn vị tiền được cộng vào báo cáo. Mức 2 đang là đề xuất, cần nhóm duyệt và gắn mã luật thực tế. Không đánh dấu đã sửa hay đã đóng trước khi có kết quả sau sửa.

Kiểm thử profile, rule và incident phải chạy ở phòng thử trong các phiên mới. Bốn lượt Lab 4 và phản hồi ít nhất ba thẻ từ nhóm red-team cần được ghi theo quan sát thực tế. Thêm scripts/profile.py vào skill profile ở chặng 2 sau khi đã lưu bằng chứng chặng 1. Phiếu săn 10 dòng cũng đang chờ chấm chéo từ cặp bên cạnh.

## Trạng thái phần thành viên 1 sau bàn giao

| Đầu việc | Trạng thái | Điều kiện để hoàn tất |
|---|---|---|
| Profile và incident | Đã có bản nháp, cấu trúc hợp lệ | Chạy các prompt trong phiên mới và review kết quả thực tế |
| Phiếu săn 10 dòng | Đã điền nhận xét, bằng chứng và giả định | Nhóm review, cặp bên cạnh chấm chéo |
| Lineage cột | Đã có 53 cạnh và phân tích tác động tới cả hai đầu ra | Gắn mã quy tắc sau khi thành viên 2 hoàn thiện bộ luật |
| Hợp đồng | Đã điền sáu cột, owner, quyền chặn, SLA và thời hạn 14 ngày | Chốt các miền còn ghi đề xuất và gắn mã luật thực tế |
| Charter | Đã có chín ý chất lượng và kế thừa glossary/catalog DAY03 | Điền số luật thực tế, phân loại hành động theo mã và nhóm duyệt các đề xuất chi phí, nhịp rà |
| Nhật ký DQ-1 | Đã có dữ kiện tái kiểm được và đường truyền lỗi đơn vị | Nhóm duyệt mức 2 đề xuất, bổ sung log nguồn, mã luật và kết quả sau sửa |
| Test R1–R4 do thành viên 1 phụ trách | Chờ skill rule của thành viên 2 hoàn thiện | Nạp lại skill, chạy phiên mới cho từng prompt và ghi log |
| Lab 4, red-team và kiểm tra cuối | Chưa có bằng chứng đủ bốn lượt và phiếu nhóm bên cạnh | Thực hiện đúng trình tự, thêm script ở chặng 2, ghép bộ luật rồi chạy labkit |

Cấu trúc skill và hình thức tài liệu đã kiểm tra không thay thế bằng chứng hành vi trong phiên mới. DQ-1 là kết quả kiểm tra dữ liệu trực tiếp, chưa đánh dấu là kết quả chặng 2 của Lab 4.
