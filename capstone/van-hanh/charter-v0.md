# Charter quản trị dữ liệu CaseCo · v0 · Nhóm DA

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

Nội dung kế thừa charter DAY03, giữ nguyên ngày đo và mục tiêu đã ghi nhận ở DAY03.

- Ai sở hữu chương trình catalog (chức danh): Trưởng Văn phòng Governance (Chủ tịch Hội đồng dữ liệu) chịu trách nhiệm chung về khung vận hành catalog; từng bộ dữ liệu trong catalog do một chức danh nghiệp vụ cụ thể làm owner (không giao cho Data Engineering hay IT).
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): `11/11` bộ dữ liệu (`100%`: owner `11/11`, mô tả đã duyệt `11/11`, dữ liệu cá nhân `11/11`), đo ngày `2026-12-02` bằng `python3 -m labkit` trên 11 bộ dữ liệu lõi của pipeline doanh thu và dữ liệu tài xế CaseCo.
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): Trước ngày `2027-03-02`, đạt độ phủ "đủ cả ba" `>= 90%` cho toàn bộ các bảng Tier-1 phục vụ báo cáo tài chính, vận hành và marketing; kèm chỉ số chất lượng: `>= 95%` bảng qua kiểm tra chọn mẫu hằng tháng khớp đúng schema và đơn vị tiền tệ thực tế, `0` mô tả `[AI, chưa duyệt]` tồn quá 14 ngày và `100%` bộ dữ liệu xuất hiện trong lineage tự động phải có dòng trong catalog.
- Quy tắc mô tả do AI viết: Mọi mô tả bảng/cột hoặc thuật ngữ do AI gợi ý khi chưa có người rà soát phải bắt đầu bằng tiền tố `[AI, chưa duyệt]` và không được tính vào "mô tả đã duyệt" khi đo độ phủ. Steward phải đối chiếu lại SQL và dữ liệu thực tế trước khi bỏ tiền tố (khi bỏ tiền tố, Steward chịu trách nhiệm như tự viết). AI không được tự chọn owner, steward, cột dữ liệu cá nhân hay CDE; không đưa giá trị dữ liệu cá nhân thật vào prompt.
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): Steward hoặc đại diện khối nghiệp vụ đề xuất (`Nháp`) -> Steward miền kiểm tra đủ 3 thành phần (sự kiện, khoảng thời gian, hệ thống nguồn), phần loại trừ và đối chiếu với SQL (`Chờ duyệt`) -> Người duyệt đúng tầng ký ban hành: `Owner của mảng` nếu thuật ngữ chỉ dùng nội bộ 1 khối, hoặc `Chủ tịch Hội đồng dữ liệu` nếu dùng chung nhiều khối (không ghi chung chung là "Hội đồng") -> chuyển trạng thái `Đã duyệt` kèm số phiên bản và ngày hiệu lực.
- Nhịp rà lại catalog và glossary: Steward rà soát hằng tháng và ngay khi có thay đổi schema/pipeline (hoặc khi `python3 scripts/lineage.py --ghi` cảnh báo bộ dữ liệu mới chưa có trong catalog); Chủ tịch Hội đồng dữ liệu cùng các Owner nghiệp vụ rà soát và ký xác nhận toàn diện hằng quý.
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: Có thể bị làm đẹp bằng cách dùng AI sinh mô tả hàng loạt rồi gỡ `[AI, chưa duyệt]` mà không kiểm chứng thực tế, viết mô tả sáo rỗng, gán đại owner cho đội kỹ thuật, hoặc loại bớt bảng đang thiếu khỏi catalog để giữ tỷ lệ `100%`. Nhóm chặn bằng 4 lớp: (1) chỉ đếm mô tả đã bỏ tag `[AI, chưa duyệt]`; (2) đối chiếu tự động giữa `lineage.py` và catalog để phát hiện bảng bị bỏ sót; (3) kiểm tra chọn mẫu ngẫu nhiên hằng tháng đối chiếu mô tả với SQL/dữ liệu thật (như kiểm tra cột `don_vi` chứa `nghin_VND` trong `thanh_toan`); (4) Owner nghiệp vụ ký xác nhận định kỳ hằng quý.

## Lineage và chất lượng dữ liệu

Bản nháp do Codex tạo, chờ AnK17-UIT và NguyenQuangDunghe161764 duyệt các quyết định nghiệp vụ.

- Owner chương trình chất lượng dữ liệu: Chủ tịch Hội đồng dữ liệu.

  Nhóm đã xác nhận chức danh này cho DAY04. Owner từng CDE theo owners.md. Trưởng Data Engineering thực thi kiểm tra và vận hành với vai trò custodian.
- CDE trọng yếu gồm `gia_cuoc_vnd`, `trang_thai`, `tai_xe_id`, `kenh`, `so_tien`, `don_vi`. Bộ quy tắc hiện có **14 thẻ** (`DQ-R01`–`DQ-R14`) trong [quy-tac-cde.md](../chat-luong/quy-tac-cde.md), phủ đủ sáu chiều chất lượng, có quy tắc đối chiếu hai bảng (`DQ-R10`), kèm SQL chạy được trong [dq_rules.sql](../chat-luong/dq_rules.sql).
- Mức sự cố 1 ảnh hưởng quyết định chưa khoanh vùng, mức 2 đã khoanh vùng và cách ly được, mức 3 theo dõi khi chưa thấy ảnh hưởng quyết định hiện tại. Nhóm đã chốt SLA khoanh vùng tính từ lúc phát hiện là **2 giờ** cho mức 1, **8 giờ** cho mức 2, **24 giờ** cho mức 3, đồng bộ toàn bộ 14 quy tắc trong [sla.csv](../chat-luong/sla.csv).
- Phân loại hành động khi trượt đã đồng bộ theo mã: **chặn** (`DQ-R03`, `DQ-R08`, `DQ-R09`, `DQ-R13` — mức 1, 2 giờ), **cách ly** (`DQ-R01`, `DQ-R02`, `DQ-R05`, `DQ-R06`, `DQ-R07`, `DQ-R10`, `DQ-R11` — mức 2, 8 giờ), và **cảnh báo** (`DQ-R04`, `DQ-R12`, `DQ-R14` — mức 3, 24 giờ). Owner duyệt hành động, custodian thực thi.
- [Lineage cột](../chat-luong/lineage-cot.md) lần theo cả bước 3 và bước 4. Rủi ro đổi đơn vị so_tien đi thẳng vào SUM ở báo cáo doanh thu cần được ưu tiên xác minh. Bước 4 đọc bảng gốc nên cần kiểm tra riêng đường đặc trưng tài xế.
- [Hợp đồng với bên cung cấp](../chat-luong/hop-dong-chat-luong.md) bao phủ sáu cột. Báo trước 14 ngày qua #data-contracts và email tới các bên dùng. Trưởng khối Vận hành quyết định chặn nguồn chuyen_di, Trưởng khối Tài chính quyết định chặn nguồn thanh_toan. Chủ tịch Hội đồng dữ liệu ký duyệt thay đổi đơn vị tiền hoặc ảnh hưởng liên khối. Trưởng Data Engineering thực thi. Thử lại dữ liệu mẫu và các luật trước thời điểm hiệu lực.
- Ví dụ chi phí 1-10-100 của CaseCo là giả định minh họa, chờ nhóm duyệt. Với một lỗi đơn vị tiền, giả sử chi phí chặn ở nguồn là 100.000 đồng, sửa sau khi vào kho là 1.000.000 đồng, để lọt tới quyết định là 10.000.000 đồng. Giả định tương ứng với 1, 10 và 100 đơn vị công sức xử lý và đối soát, mỗi đơn vị 100.000 đồng. Đây chưa phải chi phí quan sát thực tế.
- Bản nháp do skill quy tắc và incident tạo cần được người còn lại kiểm bằng dữ liệu, SQL và bằng chứng chạy. Owner CDE đã được nhóm xác nhận trong owners.md theo catalog DAY03. Nhóm duyệt ngưỡng và ánh xạ mức sự cố cho từng luật, dùng SLA 2/8/24 giờ đã chốt. Thiếu dữ kiện thì giữ trạng thái chờ xác minh. Lưu nguồn công cụ thực tế cùng phần nhóm chỉnh, chỉ đóng sự cố sau khi có kết quả kiểm tra sau sửa.
- Đề xuất rà quy tắc và ngưỡng trước mỗi lần đổi schema, đơn vị, trạng thái hoặc logic mô hình, đồng thời rà định kỳ hàng tuần. Nhịp này chờ nhóm duyệt. Khi thay đổi phải chạy lại trên kỳ dữ liệu khác và trường hợp sạch, ghi lý do thay đổi và người duyệt.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
