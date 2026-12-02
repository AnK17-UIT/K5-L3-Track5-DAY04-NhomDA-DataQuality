# Quy định làm bài · Track 5 · Day 04

- Mỗi lỗi, quy tắc, mức sự cố và cạnh lineage phải truy được về dòng dữ liệu trong `du-lieu/`, kết quả `chay_pipeline.py` hoặc `python3 -m labkit --chay-luat`, SQL trong `du-lieu/sql/`, hoặc phiếu red-team. "Theo cảm giác" không phải bằng chứng.
- Ngưỡng là con số. Owner là một chức danh nghiệp vụ lấy từ `owners.md`; Data Engineering và IT là custodian. Claude không được chọn owner.
- Không sửa CSV trong `du-lieu/` để quy tắc xanh. Được sửa SQL pipeline trong fork để thử, nhưng lineage và kết luận dựa trên bản gốc; lấy lại bằng `git checkout du-lieu/`.
- Vai trong nhóm (Người gõ, Người đọc slide, Người thử) đổi sau mỗi chu trình, để ai cũng được gõ skill ít nhất một lần.
- Lab 4: mỗi lần chạy là một cuộc trò chuyện mới; ghi đúng kết quả Claude trả về, không sửa hộ, không chạy lại cho tới khi đẹp. Red-team phá skill của nhóm bạn bằng câu lệnh, không sửa file của nhóm bạn.
- Bạn có thể dùng Claude hoặc trợ lý AI khác để nháp quy tắc, đọc lỗi SQL hay giải thích lệnh. Mỗi quy tắc ghi dòng **Nguồn:** (`Claude`, `Nhóm` hoặc `Claude, nhóm sửa`); nháp của Claude chỉ tính khi nhóm đã duyệt. Mỗi người tự viết bài cá nhân và phiếu ra lớp.
- Quy tắc SQL phải bắt **loại lỗi**, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác.
- Đọc kỹ SKILL.md và script của nhóm khác trước khi tải lên tài khoản của mình. Không tải skill từ nguồn lạ.
- Dùng dữ liệu giả lập của CaseCo. Giữ dữ liệu cá nhân thật, thông tin mật nơi làm việc, mật khẩu và khóa API ngoài skill, repo nhóm và prompt. Bài viết cá nhân về nơi làm việc: đổi tên hệ thống, làm tròn số nếu cần.
- Dùng đúng kênh và mốc nộp trong [SUBMISSION.md](SUBMISSION.md). Với trường hợp nộp muộn hoặc cần sửa bài sau hạn, làm theo hướng dẫn của giảng viên.
