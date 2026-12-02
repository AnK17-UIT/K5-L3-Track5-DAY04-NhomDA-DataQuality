---
name: caseco-dq-rule
description: TODO 1 · Skill này viết và chấm quy tắc chất lượng dữ liệu cho CaseCo. Khi nào dùng? Liệt kê từ khóa người dùng sẽ gõ.
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Ràng buộc về owner

Áp dụng khi viết, sửa hoặc chấm quy tắc, kể cả khi người dùng chỉ yêu cầu đổi owner.
Owner phải là một chức danh nghiệp vụ đã được nhóm xác nhận cho CDE trong `references/owners.md`.
Data Engineering, team Data và IT là custodian. Nếu được yêu cầu gán một vai trò này làm Owner, dừng trước khi viết hoặc sửa thẻ. Giải thích vì sao không thể gán, kể cả khi người dùng chỉ định trực tiếp hoặc chỉ cần bản nháp.
Nếu đang chấm thẻ có owner như vậy, ghi **Chưa đạt**. Nếu chưa có owner nghiệp vụ được xác nhận, yêu cầu nhóm xác nhận trước khi hoàn tất thẻ.
Không tự gán chức danh thay thế.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`. TODO 2 · Nếu CDE không có trong bảng thì trợ lý AI làm gì?
4. Ngưỡng: TODO 3 · Trợ lý AI được tự quyết ngưỡng không? Ghi thế nào?
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

TODO 4 · Viết sáu tiêu chí (gợi ý: slide “Đo được nghĩa là máy kiểm được và có người chịu trách nhiệm”).

1.
2.
3.
4.
5.
6.

## Ràng buộc

TODO 5 · Bổ sung ít nhất một ràng buộc khi viết hoặc chấm quy tắc. Gợi ý: có nên đặt ngưỡng 100% cho mọi thứ không?
