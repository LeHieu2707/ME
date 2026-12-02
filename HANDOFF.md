# HANDOFF.md — Trạng thái Dự án & Bàn giao Phiên (Dự án ME)

> **Cập nhật lần cuối:** 02/12/2026 | **Người/Agent cập nhật:** AI Orchestrator  
> **Trạng thái tổng thể:** Tài liệu nền tảng đã được tổ chức; web build Flutter kết nối Supabase Dev thành công. S0 còn chờ xử lý lỗi SDK path để chạy debug mode.

---

## 1. Các quyết định nền tảng đã [CHỐT] (Nguồn sự thật)
AI tuyệt đối không tự ý thay đổi các hạng mục sau nếu chưa có phê duyệt từ Human Founder:
- **Sản phẩm:** **ME** — Nền tảng giúp người dùng nắm chắc giá trị bản thân, theo dõi kỹ năng, học tập, thực hành, chấm công tính giá trị/thu nhập theo thời gian thực và phát triển sự nghiệp.
- **Mobile App:** Flutter / Dart (Hỗ trợ Android & iOS, tối ưu hiệu năng cho cả máy yếu, dung lượng mục tiêu `< 30 MB`).
- **Backend & Database:** Supabase + PostgreSQL (Bắt buộc bật RLS cho mọi bảng dữ liệu người dùng).
- **Kiến trúc Giao diện đặc thù:** Tách biệt hoàn toàn thư mục `giao-dien/` (chứa file `.yaml` cấu hình màu sắc, chữ, hiệu ứng mức 0-5, `kho-thanh-phan.yaml` với 3 trạng thái `dung` / `cat` / `thu`) khỏi `ma-nguon/` để người không biết code vẫn chỉnh sửa được giao diện.
- **Định hướng thương hiệu UI:** Bảng màu chủ đạo **Đỏ + Trắng** (Thay thế bản demo cũ).

---

## 2. Các hạng mục đang [MỞ] / Đề xuất kỹ thuật cần xác nhận
Các công nghệ sau đang ở mức **Đề xuất** (chưa khóa cứng, cần xác nhận khi khởi tạo repo):
- **State management:** Riverpod
- **Routing:** `go_router`
- **Local DB (Offline cache):** SQLite (Chỉ áp dụng cho dữ liệu đã có quy tắc conflict resolution).
- **CI/CD:** GitHub Actions
- **Câu hỏi nghiệp vụ còn mở:** Chi tiết công thức tính giá trị/giờ, chính sách retention, cơ chế chống gian lận chương trình quà tặng và lựa chọn dịch vụ Analytics.

---

## 3. Việc đã hoàn thành & Bằng chứng xác minh
- [x] **Chuẩn hóa bộ tài liệu theo mô hình AI-native:** Đã tái cấu trúc tài liệu dự án cũ thành tài liệu hệ thống ở thư mục gốc và các nhóm Product, Architecture, Operations trong `docs/`.
  * *Bằng chứng:* Danh sách 7 file `.md` khởi tạo trong workspace hiện tại.
- [x] **Xác định thứ tự ưu tiên chức năng:** Đã ghi nhận roadmap từ Giai đoạn 0 đến V3 trong `docs/product/PRODUCT_BACKLOG.md`.
  * *Bằng chứng:* `docs/product/PRODUCT_BACKLOG.md` theo thứ tự Human Founder cung cấp.
- [x] **Phân rã Skill Engine:** Đã ghi nhận 5 cụm, 12 feature theo thứ tự Human Founder xác nhận trong `PRODUCT_BACKLOG.md`; mã `SK-*` là mã đề xuất.
  * *Bằng chứng:* Bảng “Phân rã Skill Engine — 5 cụm, 12 feature” trong `docs/product/PRODUCT_BACKLOG.md`.
- [x] **Ghi nhận nguyên tắc Vertical Slice:** Đã bổ sung vào backlog và quy trình Sprint để yêu cầu mỗi Increment là một lát chức năng tích hợp, có thể kiểm chứng.
  * *Bằng chứng:* `docs/product/PRODUCT_BACKLOG.md` và `docs/operations/AI_WORKFLOW.md`.
- [x] **Cập nhật lộ trình Sprint đề xuất:** Đã cập nhật mục tiêu và Increment của S0–S10 vào `PRODUCT_BACKLOG.md`; đây chưa phải kế hoạch Sprint đã chốt.
  * *Bằng chứng:* Bảng “Lộ trình Sprint đề xuất — chưa chốt” trong `docs/product/PRODUCT_BACKLOG.md`.
- [x] **Ghi nhận cấu trúc Epic:** Đã thêm cấu trúc Epic → Feature → User Story → Task → Acceptance Criteria và 15 Epic khởi tạo cùng phụ thuộc, mức ưu tiên đề xuất.
  * *Bằng chứng:* `docs/product/PRODUCT_BACKLOG.md`, mục “Epic backlog khởi tạo — đề xuất”.
- [x] **Ghi nhận thứ tự triển khai tổng thể:** Đã thêm trình tự 10 năng lực từ Foundation đến QA/Beta/Release vào `PRODUCT_BACKLOG.md`; đã đánh dấu điểm cần đối chiếu với phân rã Skill Engine và Sprint S5–S6.
  * *Bằng chứng:* `docs/product/PRODUCT_BACKLOG.md`, mục “Thứ tự triển khai tổng thể — đề xuất mới nhất” và các điểm cần thống nhất.
- [x] **Tổ chức tài liệu theo thư mục:** Đã chia tài liệu theo nhóm Product, Architecture, Operations và Reference; cập nhật hướng dẫn nạp theo nhu cầu.
  * *Bằng chứng:* `docs/README.md` và bản đồ ngữ cảnh trong `AGENTS.md`.
- [x] **Đặc tả Sprint S0:** SPEC đã được Human Founder phê duyệt, xác định Chrome trên Windows là development target của S0.
  * *Bằng chứng:* `docs/product/specs/SPEC.md`.
- [x] **Khởi tạo Flutter bootstrap:** App Flutter chạy trên nền tảng Web, có cấu hình Supabase qua `--dart-define`, kiểm tra health endpoint và hiển thị lỗi cấu hình/kết nối rõ ràng.
  * *Bằng chứng:* `ma-nguon/` và `ma-nguon/README.md`.
- [x] **Kiểm tra mã nguồn S0:** `dart format`, `flutter analyze` và `flutter test` đã chạy; analyzer không có issue và test thành công.

---

## 4. Blocker & Rủi ro hiện tại
- **Supabase Dev:** Cấu hình trong `.env.local.json` hợp lệ; GET `/auth/v1/health` trả HTTP 200. File cấu hình được Git ignore, không chia sẻ key trong hội thoại.
- **Giới hạn môi trường:** Chrome là target S0 hiện tại; Android/iOS chưa được chạy do thiếu toolchain tương ứng.
- **Debug mode:** `flutter run -d chrome` và `flutter run -d web-server` thất bại với lỗi `SDK root directory not found: /C:/Users/lethe/.puro/.../flutter_web_sdk/`. Tuy nhiên `flutter build web` thành công và bản build đã chạy trên Chrome, hiển thị rõ lỗi thiếu `SUPABASE_URL`.
- **Bảo vệ secrets:** Đã quét source/tài liệu; không phát hiện credential hard-code. Git mới khởi tạo nên file dự án đang untracked, chưa có baseline commit để so sánh diff. File `.env.local.json` được Git ignore.
- **Bằng chứng kết nối:** `flutter build web --dart-define-from-file=.env.local.json` thành công; mở build trên Chrome hiển thị “Kết nối Supabase Dev thành công.” `GET /auth/v1/health` trả HTTP 200.
- **Còn cần xác minh:** Xử lý lỗi SDK-root để nghiệm thu debug mode.

---

## 5. Bước tiếp theo
1. Engineering xử lý lỗi SDK-root của Puro/Flutter để chạy debug mode và nghiệm thu AC-S0-01.
2. Sau khi vượt qua debug smoke test, rà soát Quality Gate độc lập và chốt nghiệm thu Sprint S0 với Human Founder.
3. Sau khi các AC của S0 được xác nhận, đặc tả S1; không bắt đầu S1 khi chưa thống nhất trạng thái nghiệm thu S0.