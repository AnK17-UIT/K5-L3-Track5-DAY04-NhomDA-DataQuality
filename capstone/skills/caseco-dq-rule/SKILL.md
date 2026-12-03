---
name: caseco-dq-rule
description: Viết hoặc chấm quy tắc chất lượng dữ liệu CaseCo khi người dùng yêu cầu “viết quy tắc DQ”, “chấm quy tắc”, “đặt ngưỡng” hoặc “viết truy vấn SQLite đo chất lượng” cho dữ liệu chuyến đi và thanh toán.
---

# Viết và chấm quy tắc chất lượng dữ liệu CaseCo

## Viết quy tắc

1. Xác định quyết định nghiệp vụ cần hỗ trợ và phần tử dữ liệu trọng yếu (CDE). Hỏi khi thiếu thông tin làm thay đổi quy tắc.
2. Điền đủ bảy trường trong [thẻ quy tắc](assets/the-quy-tac.md). Tra [hướng dẫn xác minh owner](references/owners.md) trước khi gắn owner. Nếu chưa xác minh được hoặc người dùng đề xuất team Data hay IT, giải thích vai trò hỗ trợ của các đội này, hỏi ai có quyền quyết định nghiệp vụ và vẫn trả thẻ nháp nếu có thể. Ghi `Chưa xác nhận — cần owner nghiệp vụ` và giữ trạng thái nháp.
3. Dùng ngưỡng được owner phê duyệt hoặc có trong chính sách áp dụng. Có thể nêu ngưỡng đề xuất kèm cơ sở và ghi `Đề xuất — chờ owner phê duyệt`. Nếu chưa có căn cứ để đề xuất, ghi `Chưa xác định`. Dùng 100% khi nghiệp vụ yêu cầu không có ngoại lệ trong tập đo đã định nghĩa.
4. Viết truy vấn SQLite chỉ đọc theo lược đồ thực tế của `chuyen_di` và `thanh_toan`, chỉ dùng bảng cần cho quy tắc. Nếu thiếu lược đồ, nêu giả định và đánh dấu SQL minh họa. Nêu cửa sổ đo, cách xử lý `NULL`, cấp độ đếm và điều kiện loại trừ. Khi mẫu số bằng 0, báo không có mẫu để đánh giá. Với phép nối, tránh nhân bản đơn vị đo.

## Bảng kiểm chấm quy tắc

Chấm **Đạt** khi đủ cả sáu tiêu chí sau.

1. Nêu quyết định nghiệp vụ và CDE cụ thể, gắn với bảng và cột hoặc khóa.
2. Chọn một chiều chất lượng phù hợp với sai lệch đang đo.
3. Xác định đơn vị, tập bản ghi áp dụng, kỳ đo và ngoại lệ.
4. Định nghĩa điều kiện đếm và cách tính đủ rõ để SQLite thực thi trên lược đồ đã xác minh, với cách xử lý dữ liệu thiếu và tập đo rỗng.
5. Có ngưỡng định lượng, đơn vị và toán tử so sánh rõ ràng, kèm phê duyệt hoặc chính sách áp dụng.
6. Có owner nghiệp vụ đã xác nhận, với thẩm quyền quyết định khi quy tắc trượt.

Nếu thiếu tiêu chí, trả **Chưa đạt**, liệt kê mục trượt và viết lại thẻ theo mẫu. Giữ bản viết lại ở trạng thái nháp nếu cần dữ kiện, owner hoặc phê duyệt. Xem [ví dụ chấm và SQL](references/vi-du.md) khi cần mẫu cụ thể.
