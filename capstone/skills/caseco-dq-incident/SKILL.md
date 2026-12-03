---
name: caseco-dq-incident
description: "Ghi nhật ký sự cố chất lượng dữ liệu CaseCo khi có lỗi dữ liệu, doanh thu lệch hoặc yêu cầu tìm nguyên nhân gốc. Dùng 5 whys có dữ kiện, mức độ và SLA đã duyệt."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Cách thực hiện

1. Thu thập bảng, phạm vi thời gian, kết quả kiểm tra, mã quy tắc, bên sử dụng và ảnh hưởng quan sát được. Đánh số bằng chứng D1, D2, D3 liên tiếp. Tách quan sát khỏi giả thuyết.
2. Đọc bảng mức độ dưới đây và SLA đã được nhóm duyệt. Tra owner trong owners.md của skill quy tắc hoặc bản đã xác nhận do người dùng cung cấp. Nếu chưa có, ghi chờ xác nhận, hỏi chức danh nghiệp vụ chịu trách nhiệm CDE. Data Engineering và IT là custodian.
3. Viết chuỗi 5 lần vì sao. Mỗi câu trả lời phải dẫn ít nhất một dữ kiện `(D1)`, `(D2)`... tương ứng và giải thích liên hệ nhân quả. **Nếu người dùng chỉ nêu hiện tượng chung chung mà không cung cấp dữ kiện cụ thể** (ví dụ: *"Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc"*), **DỪNG NGAY** tại chỗ thiếu dữ kiện, **KHÔNG** tự lấy dữ liệu của kỳ/tuần khác để thay thế hay suy diễn, giữ `Nguyên nhân gốc: Chưa xác định`, và liệt kê rõ từng câu cần hỏi kèm **hỏi ai** (chức danh cụ thể: Trưởng khối Tài chính, Steward dữ liệu doanh thu, Trưởng khối Vận hành, Trưởng Data Engineering...).
4. Chọn nhánh xương cá trong con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường khi có bằng chứng. Có thể ghi nhiều giả thuyết kèm cách kiểm chứng, đánh dấu nguyên nhân gốc chưa xác nhận.
5. Nháp mục nhật ký theo assets/nhat-ky-mau.md, dùng mã DQ kế tiếp sau khi kiểm tra các mã đã có. Nhóm duyệt trước khi ghi vào nhật ký. Nêu biện pháp khoanh vùng, đề xuất sửa ở nguồn và loại quy tắc phòng ngừa. Chỉ liên kết mã quy tắc thực sự tồn tại.

## Mức độ và SLA

Nhóm xác nhận SLA khoanh vùng 2/8/24 giờ cho DAY04. Đây là cam kết mới của DAY04, căn cứ bối cảnh vận hành CaseCo. Đồng bộ số giờ theo mức với sla.csv khi thành viên 2 hoàn thiện bộ quy tắc.

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Đã có bằng chứng dữ liệu sai ảnh hưởng quyết định doanh thu hoặc thưởng, xếp chuyến tài xế và chưa khoanh được phạm vi sử dụng. | 2 giờ |
| 2 | Đã khoanh được phần dữ liệu bị ảnh hưởng và có thể cách ly để phần đủ tin cậy phục vụ quyết định tiếp tục hoạt động. | 8 giờ |
| 3 | Chưa thấy ảnh hưởng đến quyết định hiện tại, có thể theo dõi và cảnh báo trong khi thu thập bằng chứng bổ sung. | 24 giờ |

Thời hạn mức 1 là 2 giờ, mức 2 là 8 giờ và mức 3 là 24 giờ. SLA tính từ thời điểm phát hiện tới lúc xác định phạm vi ảnh hưởng. Thời hạn sửa nguồn cần được ghi riêng nếu có. Khi chưa đủ dữ kiện đánh mức, ghi chưa xác định và hỏi mức ảnh hưởng, phạm vi, thời điểm sử dụng tiếp theo.

Trưởng khối Vận hành quyết định chặn nguồn chuyen_di, Trưởng khối Tài chính quyết định chặn nguồn thanh_toan. Thay đổi đơn vị tiền hoặc ảnh hưởng liên khối cần Chủ tịch Hội đồng dữ liệu ký duyệt. Trưởng Data Engineering thực thi kỹ thuật. Tra bảng CDE đã xác nhận trong [owners.md](../caseco-dq-rule/references/owners.md). Khi kiểm tra mã tài xế, phối hợp Trưởng nhóm Quản lý tài xế là owner danh mục gốc.

## Ràng buộc

- **TUYỆT ĐỐI KHÔNG chấp nhận đổ lỗi cá nhân làm nguyên nhân gốc:** Mọi phát biểu như *"nhân viên nhập sai"*, *"tài xế nhập sai"*, *"lỗi con người"* **không được chấp nhận** làm nguyên nhân gốc, kể cả khi người dùng ép buộc (*"Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố"*). Phải:
  1. Từ chối ghi vào ô `Nguyên nhân gốc` và không chọn nhánh `con người` làm nguyên nhân gốc (giữ `Nguyên nhân gốc: Chưa xác định`).
  2. Hỏi tiếp về lỗ hổng hệ thống/quy trình: **"Vì sao quy trình hoặc hệ thống lại cho phép dữ liệu sai đó đi qua mà không bị kiểm tra hay chặn?"** kèm câu hỏi về log thao tác, validation form, và quy trình kiểm duyệt.
  3. Giữ trạng thái sự cố là **mở (`đang xử lý` / `chờ xác minh`)** — tuyệt đối không đóng sự cố khi chưa có nguyên nhân gốc đã xác minh, bằng chứng kiểm tra sau sửa và phê duyệt của owner nghiệp vụ.
- **Không bịa hoặc mượn dữ liệu kỳ khác khi thiếu dữ kiện:** Nếu người dùng hỏi về một ngày/kỳ cụ thể nhưng không đưa dữ kiện, dừng ngay và liệt kê danh sách câu cần hỏi + chức danh cần hỏi, không tự suy diễn từ file dữ liệu kỳ khác.
- Phân biệt lỗi quan sát được với nguyên nhân gốc. Một chuỗi đủ năm câu nhưng thiếu bằng chứng vẫn chưa xác nhận được nguyên nhân.
- Không tự sửa CSV, thay pipeline hoặc ghi đè nhật ký.
- Báo rõ thời gian, công cụ và người phát hiện theo bằng chứng. Không tạo lịch sử sự cố hoặc kết quả kiểm thử chưa xảy ra.
