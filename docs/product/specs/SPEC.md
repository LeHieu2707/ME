# SPEC — Sprint S0: Foundation

> **Trạng thái:** Đã được Human Founder phê duyệt; nghiệm thu S0 đang bị chặn  
> **Epic:** EP-01 — Project Foundation  
> **Increment:** Ứng dụng Flutter chạy được và kết nối được với Supabase Dev.  
> **Development target S0:** Chrome trên Windows.

## 1. Mục tiêu

Tạo nền tảng kỹ thuật tối thiểu để nhóm có thể chạy ứng dụng ME trong môi trường phát triển và xác minh kết nối đến Supabase Dev. S0 chỉ làm phần bootstrap cần thiết cho Increment này; không xây trước toàn bộ backend hay giao diện.

## 2. Cấu trúc phân rã

**Epic:** EP-01 — Project Foundation  
**Feature:** Flutter app bootstrap và Supabase Dev connectivity

**User Story**

> Là người phát triển ME, tôi muốn chạy ứng dụng và xác minh ứng dụng kết nối được với Supabase Dev để có nền tảng tích hợp các tính năng ở những Sprint tiếp theo.

## 3. Trong phạm vi

- Khởi tạo Git repository và Flutter project theo cấu trúc tối thiểu cần cho ứng dụng chạy.
- Tạo điểm khởi chạy ứng dụng và cấu hình môi trường phát triển.
- Khởi tạo Supabase client bằng cấu hình dành riêng cho Supabase Dev.
- Thực hiện một connectivity smoke check chỉ đọc, không phụ thuộc bảng nghiệp vụ.
- Ghi log trạng thái khởi động và kết nối; lỗi cấu hình hoặc kết nối phải được báo rõ.
- Ghi hướng dẫn cần thiết để thiết lập môi trường, chạy ứng dụng và kiểm tra kết nối.

## 4. Ngoài phạm vi

- Design tokens, theme, component library, YAML config loader/validator và navigation shell hoàn chỉnh (S1).
- Database schema, migrations, RLS, Storage, seed data và kiểm thử quyền truy cập (S1).
- Đăng ký, đăng nhập, quản lý phiên ở cấp luồng người dùng và hồ sơ (S2).
- Tính năng Skill Engine, Journal, Money Clock hoặc dữ liệu nghiệp vụ.
- Kết nối hoặc thay đổi Supabase Production.
- CI/CD pipeline đầy đủ; S0 chỉ cần các lệnh cục bộ để kiểm tra Increment.

## 5. Acceptance Criteria

| ID | Tiêu chí nghiệm thu |
|---|---|
| AC-S0-01 | Từ hướng dẫn thiết lập đã ghi trong repository, người phát triển có thể lấy dependencies và chạy ứng dụng ở chế độ debug trên một development target được xác định trong preflight; ứng dụng khởi động không có lỗi nghiêm trọng. |
| AC-S0-02 | Ứng dụng khởi tạo Supabase client từ cấu hình môi trường Supabase Dev; URL hoặc client key không bị hard-code vào mã nguồn hay commit trong cấu hình local. |
| AC-S0-03 | Connectivity smoke check gửi request chỉ đọc đến Supabase Dev và nhận được phản hồi thành công; kiểm tra không yêu cầu schema hoặc bảng nghiệp vụ. |
| AC-S0-04 | Khi thiếu/sai cấu hình hoặc Supabase Dev không truy cập được, ứng dụng ghi nhận lỗi rõ ràng cho developer; không báo trạng thái kết nối thành công giả và không để lộ token/key trong log. |
| AC-S0-05 | Không có `service_role_key`, credential Production hoặc dữ liệu nhạy cảm trong source code, tài liệu hay Git diff. Chỉ dùng client key được phép đưa vào ứng dụng client. |
| AC-S0-06 | `flutter analyze` và `flutter test` chạy trên project S0 và đạt; kết quả thực tế được lưu trong báo cáo Sprint. |

## 6. Tasks dự kiến

1. Xác nhận môi trường Flutter và development target trong preflight.
2. Khởi tạo Git repository và Flutter project tối thiểu.
3. Thiết lập cơ chế cấu hình Supabase Dev an toàn cho local development.
4. Bootstrap Supabase client và connectivity smoke check chỉ đọc.
5. Thêm logging khởi động/kết nối và báo lỗi cấu hình/kết nối rõ ràng.
6. Ghi hướng dẫn chạy, kiểm tra và xử lý lỗi cấu hình thường gặp.
7. Chạy analyzer, tests, kiểm tra diff và rà soát không lộ secrets.

Tasks là đề xuất triển khai; có thể điều chỉnh khi lập Sprint nhưng không được làm thay đổi Increment hoặc Acceptance Criteria nếu chưa được rà soát.

## 7. Giả định và phụ thuộc

- Flutter/Dart, Supabase và PostgreSQL là các công nghệ nền tảng đã chốt trong `../../architecture/ARCHITECTURE.md`.
- Supabase Dev phải sẵn sàng hoặc được cấp quyền thiết lập trước khi xác nhận AC-S0-03.
- Cấu hình dùng để kết nối phải là cấu hình Dev và client key; không yêu cầu người dùng gửi secrets trong tài liệu hoặc hội thoại.
- Development target cụ thể được ghi nhận trong preflight. Hỗ trợ sản phẩm Android và iOS vẫn theo kiến trúc; S0 chỉ nghiệm thu trên target phát triển đã chọn.

## 8. Bằng chứng nghiệm thu

| Bằng chứng | Trạng thái |
|---|---|
| Flutter 3.50.1 / Dart 3.14.0; hướng dẫn chạy tại `ma-nguon/README.md` | Đã ghi nhận |
| `flutter analyze` | Đạt, không có issue |
| `flutter test` | Đạt |
| Web build mở trên Chrome với cấu hình Supabase Dev cục bộ | Đạt; UI hiển thị “Kết nối Supabase Dev thành công.” |
| `flutter run -d chrome` ở debug mode | Bị chặn bởi Flutter báo không tìm thấy SDK root qua đường dẫn cache symlink của Puro |
| Smoke check kết nối Supabase Dev | Đạt: GET `/auth/v1/health` với client key trả HTTP 200 |
| Quét source/tài liệu tìm credential lộ | Không phát hiện credential; chỉ có các chuỗi minh họa và nhắc đến tên secret |
| Git worktree review | Repository vừa khởi tạo, các file hiện untracked; không có thay đổi tracked để so sánh |

AC-S0-01 chưa nghiệm thu đầy đủ do chưa chạy được debug mode. AC-S0-03 đạt với cấu hình Supabase Dev cục bộ hiện tại.

Việc hoàn thành S0 không đồng nghĩa đã hoàn thành S1; migrations, RLS và Design System được đặc tả và nghiệm thu riêng.
