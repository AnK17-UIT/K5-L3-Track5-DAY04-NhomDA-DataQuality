# Owner theo CDE

Bảng do nhóm xác nhận cho DAY04, đối chiếu catalog DAY03 và RACI DAY02. Tên chức danh được giữ nguyên để đồng bộ thẻ, SLA và hợp đồng.

| CDE | Owner nghiệp vụ | Steward | Custodian |
|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Trưởng Data Engineering |
| thanh_toan.so_tien, thanh_toan.don_vi | Trưởng khối Tài chính | Steward dữ liệu doanh thu | Trưởng Data Engineering |
| chuyen_di.trang_thai | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Trưởng Data Engineering |
| chuyen_di.tai_xe_id | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Trưởng Data Engineering |
| chuyen_di.kenh | Trưởng khối Vận hành | Steward dữ liệu chuyến đi | Trưởng Data Engineering |

Trưởng nhóm Quản lý tài xế sở hữu danh mục gốc tai_xe_ung_dung, tai_xe_ho_so và tai_xe_thanh_toan. Khi đối chiếu chuyen_di.tai_xe_id, phối hợp với chức danh này và Steward dữ liệu tài xế. Owner của cột trong bảng chuyến đi vẫn theo dòng tương ứng ở trên.

## Quyền quyết định và thời hạn đã xác nhận

- Chủ tịch Hội đồng dữ liệu là owner chương trình chất lượng dữ liệu DAY04 theo xác nhận của nhóm.

- Trưởng khối Vận hành quyết định chặn nguồn chuyen_di. Trưởng khối Tài chính quyết định chặn nguồn thanh_toan. Trưởng Data Engineering thực thi kỹ thuật.
- Chủ tịch Hội đồng dữ liệu ký duyệt thay đổi đơn vị tiền hoặc thay đổi ảnh hưởng liên khối theo xác nhận của nhóm và RACI DAY02.
- SLA khoanh vùng tính từ lúc phát hiện là 2 giờ cho mức 1, 8 giờ cho mức 2 và 24 giờ cho mức 3. Nhóm chốt mới cho DAY04, các tài liệu DAY02–DAY03 chưa quy định các số giờ này.
- Báo trước thay đổi kiểu hoặc đơn vị 14 ngày qua #data-contracts và email tới các bên dùng. Cam kết đã có ở hợp đồng chuyen_di DAY03, nhóm xác nhận áp dụng cho hợp đồng hai nguồn DAY04.

## Nguồn đối chiếu

- [RACI DAY02](../../../../../K5-L3-Track5-DAY02-TapDoanBaChan-GovernanceCouncil/capstone/van-hanh/raci.md)
- [Catalog DAY03](../../../../../K5-L3-Track5-DAY03-NhungAnhChang3ChanPlus-MetadataCatalog/capstone/catalog/README.md)
- [Hợp đồng chuyến đi DAY03](../../../../../K5-L3-Track5-DAY03-NhungAnhChang3ChanPlus-MetadataCatalog/capstone/catalog/hop-dong-chuyen-di.md)

Các đường dẫn DAY02–DAY03 dùng để đối chiếu trong workspace chứa các repo cùng cấp. Khi nhận riêng fork DAY04, dùng bảng đã xác nhận trong file này.
