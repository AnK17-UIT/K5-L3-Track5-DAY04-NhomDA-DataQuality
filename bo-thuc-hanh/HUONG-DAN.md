# Ngày 4 · Bộ thực hành skill Claude cho chất lượng dữ liệu

Hôm nay mỗi nhóm dạy Claude ba việc của người làm chất lượng dữ liệu, bằng ba skill:

| Skill | Xây ở | Việc |
|---|---|---|
| `caseco-dq-profile` | Chu trình 1 | Lập hồ sơ một bảng, gắn mỗi lỗi với một trong sáu chiều |
| `caseco-dq-rule` | Chu trình 2 | Viết và chấm quy tắc: chiều, CDE, ngưỡng, cách đo, owner, khi trượt |
| `caseco-dq-incident` | Chu trình 3 | Ghi sự cố, 5 lần “vì sao”, nhánh xương cá |

## Trong thư mục này

- `skill-mau/`: bản gốc của ba skill có chỗ trống `TODO`, để đối chiếu. Bạn điền **bản trong `capstone/skills/`**; bản đó mới được chấm.
- `bo-sung/`: script `profile.py`, chỉ mở ở chặng 2 của Lab 4.
- `kiem-thu.md`: câu lệnh thử cho từng skill và tiêu chí đạt. Ghi kết quả vào `capstone/skills/kiem-thu.md`.
- `the-red-team.md`: thẻ “phá skill” dùng ở chặng 3 của Lab 4.

Dữ liệu nằm ở thư mục `du-lieu/` tại gốc repo (không nằm trong thư mục này):

- `du-lieu/chuyen_di_10_dong.csv`: 10 dòng của chu trình 1.
- `du-lieu/chuyen_di_tuan48.csv`, `du-lieu/thanh_toan_tuan48.csv`: dữ liệu CaseCo tuần 23–29/11/2026 cho Lab 4, trích lúc 06:00 ngày 30/11/2026. Có lỗi cài sẵn. Toàn bộ là dữ liệu giả lập.

## Chuẩn bị máy (làm trước giờ học)

1. Đăng nhập claude.ai. Skills có ở các gói Free, Pro, Max, Team và Enterprise.
2. Bật **Code execution and file creation** trong Settings › Capabilities (giao diện mới gọi là “Create and edit files”). Skills cần tính năng này. Với gói Team hoặc Enterprise, owner của tổ chức phải bật trước.
3. Mở **Customize › Skills** và tìm được nút tải skill lên.

Không có tài khoản: ngồi cùng một bạn có tài khoản, hoặc dán nội dung SKILL.md vào đầu cuộc trò chuyện để thử. Cách dán chỉ để luyện viết hướng dẫn; nó không thử được việc Claude tự chọn skill theo `description`.

## Đóng gói và tải lên

1. Tên thư mục phải trùng trường `name` trong SKILL.md. `name` chỉ gồm chữ thường, số và dấu gạch ngang, tối đa 64 ký tự.
2. `description` tối đa 200 ký tự: claude.ai từ chối file ZIP nếu dài hơn, và `labkit` báo lỗi trước. Claude chỉ đọc dòng này để quyết định có mở skill hay không, nên hãy viết rõ khi nào dùng.
3. Nén **cả thư mục**, không nén các file bên trong:

       zip -r caseco-dq-profile.zip caseco-dq-profile/
       unzip -l caseco-dq-profile.zip     # mọi dòng phải bắt đầu bằng caseco-dq-profile/

   Trên Windows: chuột phải vào thư mục › Send to › Compressed (zipped) folder.
4. Customize › Skills › tải ZIP lên › bật skill.
5. Mở **cuộc trò chuyện mới**, đính kèm file CSV, gõ một câu lệnh trong `kiem-thu.md`. Xem các bước Claude làm để chắc skill đã được mở.

## Quy tắc an toàn cho skill

- Không đưa dữ liệu thật, dữ liệu cá nhân, mật khẩu hay khóa API vào skill. Ai nhận skill cũng nhận đủ các file trong đó.
- Đọc kỹ skill của người khác trước khi bật: skill có thể chứa lệnh hoặc script.

Nguồn: support.claude.com “Use skills in Claude”, claude.com/docs/skills/how-to.
