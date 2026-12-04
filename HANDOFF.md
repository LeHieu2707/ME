# HANDOFF.md — Trạng thái Dự án & Bàn giao Phiên (Dự án ME)

> **Cập nhật lần cuối:** 04/12/2026 | **Người/Agent cập nhật:** AI Orchestrator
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
- **Bản demo giao diện HTML:** Giữ phong cách UI_UX, Moti/Pinterest, Journal và Evidence hiện có. Splash chạy hoạt họa trước khi fade; sau đó một khung xám duy nhất bung ra một lần khi vào app, rồi màn mặc định là Skill. Điều hướng thường không chạy lại reveal. Bỏ status/header chrome phía trên các trang; giữ tiêu đề nội dung chính. Dock kính mờ còn 5 mục, hẹp hơn, không có Profile; avatar cố định góc trên bên phải mở Profile và ảnh đã chọn được đồng bộ lên avatar. Profile có mục Settings gập/mở với công tắc theme Light/Dark dạng mặt trời/mặt trăng và mức hiệu ứng 0–5. Nhãn thương hiệu màn hình nằm ngang hàng với avatar; màu chữ đổi theo nền thay đổi theo theme, còn chữ trên surface có màu cố định giữ tương phản phù hợp. Dock đang chọn dùng đỏ thương hiệu `--red`, icon/text trắng và không nhấc lên. Ngày Journal được tạo kiểu vé xem phim nghiêng, có backing đỏ thương hiệu lệch xuống dưới vé. Một số CTA chính dùng đỏ thương hiệu với chữ trắng; các nút còn lại vẫn thích nghi theme. Màn start tự chạy, không còn nút CTA; logo, vòng orbit, tiles và chữ xuất hiện nhẹ nhàng rồi fade trước khi vào Skill. Moti giữ wordmark `MOTI.`, tìm kiếm/lọc, lưới video/affiliate hai cột, gắn tag và vuốt sang bài học. Evidence mở qua Today. Có thể thêm link HTTPS TikTok/YouTube và mở player riêng chỉ có pause/continue, không có progress bar. Đây là mô phỏng HTML: chưa tích hợp native Share Target hoặc backend/lưu bền; link TikTok rút gọn cần native app phân giải và khả năng điều khiển/phát nhúng còn phụ thuộc nền tảng. Toàn bộ UI bằng tiếng Anh.
  * *Bằng chứng:* `UI_UX/demo.html`; Playwright xác nhận splash tự chạy không có nút start, animation đợi hoàn tất rồi fade trước khi vào Skill, 5 mục dock, Profile/theme toggle, Moti search và Today → Evidence; không lặp reveal khi điều hướng và không tràn ngang ở 320, 390, 768, 1440px. Lượt kiểm tra giao diện gần nhất: dock active dùng đỏ thương hiệu `rgb(211, 46, 39)`, chữ/icon trắng, không transform nhấc. Journal ticket có nền thông tin màu ngà, backing đỏ lệch dưới và Save Journal đỏ/trắng. Các CTA chọn lọc có đỏ/trắng; các nút khác vẫn theo theme. Không có JS exception. Moti giữ `MOTI.` trong nội dung.
  * *Cập nhật tương tác:* Thanh thương hiệu/avatar ẩn khi cuộn nội dung lên và hiện lại khi cuộn xuống; nền thanh dùng màu `--paper` theo theme để che nội dung phía sau. Nút `Practice` trong Skill mở trang con (không thêm dock item, tab Skills vẫn active), có bốn gợi ý kỹ năng và bài tập ngắn có thể ghi nhận trong phiên demo. Nội dung gợi ý được đánh dấu rõ là mẫu, không phải dữ liệu tuyển dụng trực tiếp. Các nút hành động nền tối/sáng được đảo màu theo theme để tăng tương phản.
  * *Tinh chỉnh header/taskbar:* Header mỏng còn 48px (cộng safe-area), avatar 32px; biểu tượng theo từng màn hình được thay bằng logo `ME` đỏ/trắng, nhãn màn hình vẫn đổi theo trang. Nội dung bắt đầu ở 56px, tạo khoảng hở 8px dưới header. Taskbar còn khoảng 49px trên mobile, giữ blur và 5 mục. Browser xác nhận ở viewport 390px, logo/avatar căn tâm `0px`, Moti wordmark trong nội dung không đổi; cuộn xuống 250px ẩn header, cuộn lên hiện lại. Không tràn ngang ở 320, 390, 768, 1440px và không có JavaScript exception.
  * *Journal, actions & splash:* Vé ngày Journal có backing/bóng đỏ thương hiệu nằm lệch xuống dưới vé thông tin. Các CTA chính được nhấn bằng nền đỏ thương hiệu và chữ trắng; các nút khác giữ màu theo theme. Start screen tự chạy, không còn nút CTA; logo, vòng orbit, tiles và chữ xuất hiện nhẹ nhàng rồi fade trước khi vào Skill.
  * *Bằng chứng bổ sung:* Playwright xác nhận Practice mở từ Skill, bài tập mở rộng và ghi nhận được; ở viewport 320, 390, 768 và 1440px không tràn ngang. Header ẩn tại scrollY 240 và hiện lại khi cuộn về 200 hoặc chỉ lùi 1px; nền là `rgb(245, 244, 239)` ở Light và `rgb(29, 28, 26)` ở Dark. Dark mode đảo nút hành động thành nền `rgb(245, 242, 233)` với chữ tối. Không có JavaScript exception trong các lượt kiểm tra mới.
  * *Practice & lesson:* Hero Practice dùng gradient; bốn khóa học mẫu được trình bày như vé và hiệu ứng xé dẫn tới trang bài học con. Lesson có vùng media minh họa (placeholder, chưa có nội dung khóa học thật) cùng ba vé outcome/acceptance criteria; chỉ bật hoàn tất khi đánh dấu đủ tiêu chí. Kết quả hoàn tất chỉ tồn tại trong phiên demo. Các vé đã mở được phục hồi khi quay lại Practice hoặc hủy chuyển trang.
  * *Fade & dock:* Các trang nội dung có lớp mờ/blur ở đáy theo theme để giảm lộ phần nội dung cuối; Moti player giữ nguyên chế độ xem video riêng. Dock dùng kính mờ.
  * *Bằng chứng Playwright mới nhất:* Sau reload, Practice → lesson mở đúng trang; nút hoàn tất bị khóa ban đầu và vẫn khóa khi mới chọn 2/3 outcome, mở ở 3/3 rồi ghi nhận `SESSION COMPLETE`. Quay lại/hủy giữa chuyển trang phục hồi đủ 4 vé, bật tương tác. Data storytelling mở lại với `0 / 3 OUTCOMES CHECKED`. Không có tràn ngang tại 320, 390, 768, 1440px; không có JavaScript exception. Header lệch tâm brand/avatar `0px`; bottom fade `blur(7px)`, dock `blur(28px) saturate(1.75)`.
- **Bản nháp giao diện Figma:** Figma Agent đã tạo hai lớp gốc `Hôm nay — ME` và `ME Foundations` trong [file Figma](https://www.figma.com/design/7FDOyURUw18ZSNYH3bTWp1/Untitled). Agent báo màn hình 393×852, tông ngà/đỏ ME, nội dung tiếng Việt, văn bản chỉnh sửa được, dùng Auto Layout và có bảng style guide. Chưa xác minh trực quan (Figma không trả ảnh chụp) và chưa được Human Founder duyệt.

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
1. Tiếp tục kiểm tra trực quan và lấy ý kiến Human Founder cho bản nháp Figma và demo HTML; không coi bản nháp là thiết kế đã duyệt.
2. Engineering xử lý lỗi SDK-root của Puro/Flutter để chạy debug mode và nghiệm thu AC-S0-01.
3. Sau khi vượt qua debug smoke test, rà soát Quality Gate độc lập và chốt nghiệm thu Sprint S0 với Human Founder.
4. Sau khi các AC của S0 được xác nhận, đặc tả S1; không bắt đầu S1 khi chưa thống nhất trạng thái nghiệm thu S0.