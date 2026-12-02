# PERMISSION_POLICY.md — Chính sách Quyền hạn & Tự chủ của AI

Tài liệu này định nghĩa ranh giới quyền hạn của AI Agent dựa trên mức độ rủi ro, giúp AI tự chủ tối đa ở các tác vụ an toàn và chặn đứng các rủi ro nghiêm trọng.

---

## 1. Vùng Xanh — Tự động thực thi (Không cần xin phép)
AI được phép tự động thực hiện trong phạm vi workspace dự án:
- Đọc, tìm kiếm mọi tài liệu và mã nguồn trong repository.
- Tạo mới hoặc chỉnh sửa file code trong `ma-nguon/` và file cấu hình trong `giao-dien/` thuộc phạm vi task được giao.
- Cập nhật các file tài liệu vận hành (`HANDOFF.md`, `docs/product/SPRINT.md`, `docs/product/PRODUCT_BACKLOG.md`).
- Chạy các lệnh kiểm tra cục bộ: `dart format`, `flutter analyze`, `flutter test`, `flutter build` (debug/profile).
- Xem `git status`, `git diff`, tạo branch tính năng và commit cục bộ.

---

## 2. Vùng Vàng — Thực thi có giám sát (Phải báo cáo trong Review)
AI được phép đề xuất và viết sẵn code/script nhưng **không được tự ý áp dụng lên môi trường chung** nếu chưa được review:
- Viết file SQL Migration mới (chỉ tạo file migration, chưa chạy lên staging/production).
- Thêm thư viện (dependency) mới vào `pubspec.yaml`.
- Thay đổi cấu trúc thư mục lõi hoặc thêm thành phần mới vào `kho-thanh-phan.yaml` ở trạng thái `thu`.
- Thay đổi hợp đồng dữ liệu (Data Contract) giữa lớp Giao diện và lớp Nghiệp vụ.

---

## 3. Vùng Đỏ — Bắt buộc Con người Phê duyệt (Hard Stop)
AI **TUYỆT ĐỐI CẤM** tự ý thực hiện các hành động sau dưới mọi hình thức; bắt buộc phải dừng lại và xin phê duyệt tường minh từ Human Founder:
1. **Cơ sở dữ liệu Production:** Chạy migration, sửa hoặc xóa dữ liệu trên database production.
2. **Bảo mật & Phân quyền:** Thay đổi chính sách RLS (Row Level Security), phân quyền Admin hoặc mở quyền truy cập public cho Storage bucket riêng tư.
3. **Nghiệp vụ cốt lõi & Tài chính:** Thay đổi công thức tính tiền/giờ, quy tắc cộng điểm, điều kiện cấp chứng nhận kỹ năng hoặc ngân sách/quy tắc đổi quà.
4. **Secrets & Hạ tầng:** Truy cập, chỉnh sửa hoặc in ra log các biến môi trường bí mật (`service_role_key`, API keys).
5. **Phát hành & Chi phí:** Deploy ứng dụng lên App Store / Google Play, deploy Edge Functions lên production hoặc kích hoạt dịch vụ phát sinh chi phí bên thứ ba.
6. **Xóa dữ liệu hàng loạt:** Xóa các thư mục lớn, lịch sử Git hoặc ghi đè các quyết định đã đánh dấu `[CHỐT]`.