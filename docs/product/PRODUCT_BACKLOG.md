# PRODUCT_BACKLOG.md — Thứ tự ưu tiên phát triển ME

> **Cập nhật:** 02/12/2026  
> **Nguồn:** Roadmap ưu tiên do Human Founder cung cấp. Các Epic và lộ trình Sprint được ghi nhận là đề xuất cho đến khi được xác nhận.

## Cấu trúc phân rã Product Backlog

Backlog được phân rã theo cấu trúc:

**Epic → Feature → User Story → Task → Acceptance Criteria**

Epic xác định năng lực lớn và phụ thuộc. Feature, User Story, Task và Acceptance Criteria sẽ được làm rõ dần khi chuẩn bị từng Sprint.

### Epic backlog khởi tạo — đề xuất

| Epic ID | Epic | Ưu tiên | Phụ thuộc |
|---|---|---|---|
| EP-01 | Project Foundation | P0 | — |
| EP-02 | Design System & UI Engine | P0 | EP-01 |
| EP-03 | Backend Foundation | P0 | EP-01 |
| EP-04 | Authentication & Profile | P0 | EP-02, EP-03 |
| EP-05 | Skill Catalog & Definition | P0 | EP-03 |
| EP-06 | Skill Assessment & Evidence | P0 | EP-05 |
| EP-07 | Learning & Practice | P0 | EP-05 |
| EP-08 | Achievement & Progress | P0 | EP-06, EP-07 |
| EP-09 | Home & Discovery | P0 | EP-04, EP-05, EP-08 |
| EP-10 | Journal | P1 | EP-03, EP-04 |
| EP-11 | Value Engine / Money Clock | P1 | EP-03, đặc tả công thức |
| EP-12 | Admin Portal | P1 | Quy trình quản trị nội dung/review |
| EP-13 | Community / Marketplace | Later | Nền tảng người dùng và nghiệp vụ |
| EP-14 | Radar | Later | Quyền riêng tư và vị trí |
| EP-15 | Release & Operations | P0 cho phát hành | Các luồng P0 |

**P0** thể hiện các năng lực cần thiết để tạo vòng lặp giá trị cốt lõi của MVP; không yêu cầu mọi Epic P0 phải hoàn tất trước khi phát hành.

## Thứ tự triển khai tổng thể — đề xuất mới nhất

Thứ tự này mô tả trình tự triển khai năng lực tổng thể; lộ trình Sprint và các feature chi tiết vẫn cần được đối chiếu trước khi chốt.

1. **Foundation — Nền tảng dự án:** Git, Flutter, Supabase Dev, môi trường, cấu trúc thư mục, cấu hình và logging.
2. **Design System & UI Engine:** Design tokens, theme, component library, YAML config loader/validator, navigation shell và các trạng thái Loading / Empty / Error / Success.
3. **Backend Foundation:** Database migrations, Auth, Profile, RLS, Storage, seed data và kiểm thử quyền truy cập.
4. **Core App Shell:** Đăng ký, đăng nhập, onboarding, hồ sơ, điều hướng và các màn hình khung.
5. **Skill Engine Core:** Danh mục kỹ năng, phiên bản, cấp độ, tiêu chí, rubric và trạng thái kỹ năng của người dùng.
6. **Assessment & Evidence:** Tự đánh giá, nộp bằng chứng, quy trình review, kết quả xác minh và lịch sử thành tích.
7. **Learning & Practice:** Learning path, bài học, video, bài tập và tiến độ học tập.
8. **Home & Discovery:** Tổng hợp kỹ năng, hoạt động, tiến độ và đề xuất bước tiếp theo.
9. **Journal & Value Engine:** Journal cơ bản trước; Money Clock và các công thức giá trị chỉ triển khai khi đặc tả nghiệp vụ đã được duyệt.
10. **QA, Beta & Release:** Kiểm thử xuyên suốt, bảo mật, hiệu năng, backup/restore và phát hành Beta.

Thứ tự triển khai này vẫn phải tuân thủ Vertical Slice: mỗi Increment cần tích hợp các phần cần thiết và có thể kiểm chứng; không hoàn thành toàn bộ một lớp kỹ thuật trước khi làm các lớp khác.

## Giai đoạn 0 — Nền tảng kỹ thuật (Foundation)

- Khởi tạo dự án, cấu trúc code.
- Database, API, quản lý dữ liệu.
- Đăng nhập và quản lý phiên.
- Phân quyền người dùng.
- Thiết lập giao diện, điều hướng, lưu trữ và đồng bộ dữ liệu.
- Thiết lập logging, test và CI/CD.

## Giai đoạn 1 — Tài khoản và onboarding (A)

- Đăng ký, đăng nhập.
- Hồ sơ người dùng.
- Thông tin cơ bản và mục tiêu.
- Avatar, ảnh bìa.
- Luồng onboarding có thể bỏ qua một số trường.

**Kết quả:** Người dùng có thể vào ứng dụng và bắt đầu sử dụng.

## Giai đoạn 2 — Skill Engine (E)

Đây là lõi khác biệt của MVP.

- Danh mục kỹ năng.
- Lộ trình phát triển.
- Cấp độ và cột mốc.
- Danh sách kỹ năng cần đạt.
- Bài học đóng gói.
- Video YouTube nhúng.
- Bài tập thực hành.
- Tiêu chí tự đánh giá và video mẫu.
- Nộp video hoặc bằng chứng thực hành.
- Ghi nhận trạng thái và tiến độ.

**Kết quả:** Người dùng có thể học và thực hành một kỹ năng theo một quy trình hoàn chỉnh.

### Phân rã Skill Engine — 5 cụm, 12 feature

Thứ tự và cách chia cụm được Human Founder xác nhận. Mã `SK-*` là mã đề xuất.

| Thứ tự | Cụm | Feature | Mã đề xuất |
|---:|---|---|---|
| 1 | Cụm 1 — Định nghĩa và tiêu chuẩn kỹ năng | Danh mục kỹ năng | SK-01 |
| 2 | Cụm 1 — Định nghĩa và tiêu chuẩn kỹ năng | Định nghĩa kỹ năng và phiên bản | SK-02 |
| 3 | Cụm 1 — Định nghĩa và tiêu chuẩn kỹ năng | Cấp độ và tiêu chí đánh giá | SK-03 |
| 4 | Cụm 1 — Định nghĩa và tiêu chuẩn kỹ năng | Rubric và điều kiện đạt | SK-04 |
| 5 | Cụm 2 — Khám phá và tự đánh giá ban đầu | Người dùng khám phá kỹ năng | SK-05 |
| 6 | Cụm 2 — Khám phá và tự đánh giá ban đầu | Tự đánh giá ban đầu | SK-06 |
| 7 | Cụm 3 — Học tập và thực hành | Learning Path và Lessons | SK-07 |
| 8 | Cụm 3 — Học tập và thực hành | Exercises và Practice | SK-08 |
| 9 | Cụm 4 — Bằng chứng và đánh giá | Evidence Submission | SK-09 |
| 10 | Cụm 4 — Bằng chứng và đánh giá | Assessment / Review | SK-10 |
| 11 | Cụm 4 — Bằng chứng và đánh giá | Verified Achievement | SK-11 |
| 12 | Cụm 5 — Tiến độ và lịch sử | Progress và History | SK-12 |

### Nguyên tắc triển khai — Vertical Slice

Thứ tự trên mô tả các lớp phụ thuộc và cách phân rã chức năng, không có nghĩa là hoàn tất toàn bộ một lớp kỹ thuật rồi mới chuyển sang lớp tiếp theo. Khi lập Sprint, hãy chọn một lát chức năng có thể kiểm tra và hoàn thiện xuyên suốt các phần cần thiết như data model, API/nghiệp vụ, giao diện và kiểm thử. Mỗi Sprint cần tạo ra một Increment đã kết nối, có thể trải nghiệm hoặc kiểm chứng; không dừng ở các phần kỹ thuật riêng lẻ chưa tạo thành chức năng.

## Giai đoạn 3 — Journal cơ bản (F)

- Viết và lưu nhật ký.
- Xem lại lịch sử.
- Mặc định riêng tư.
- Hỗ trợ lưu khi offline.
- Chưa triển khai AI phân tích Journal trong MVP.

## Giai đoạn 4 — Today / Discovery và trải nghiệm hằng ngày

- Màn hình Hôm nay.
- Khám phá kỹ năng và nội dung.
- Gợi ý người dùng tiếp tục học.
- Hiển thị tiến độ và hoạt động gần đây.
- Kết nối các luồng tài khoản, kỹ năng và Journal.

**Kết quả:** Người dùng có lý do quay lại ứng dụng mỗi ngày.

## Giai đoạn 5 — Hoàn thiện MVP

- Kiểm thử toàn bộ hành trình.
- Kiểm tra offline và đồng bộ.
- Kiểm tra trải nghiệm trên thiết bị.
- Kiểm tra lỗi, hiệu năng và bảo mật.
- Đo lường hành vi sử dụng.
- Phát hành MVP và thu thập phản hồi.

## Giai đoạn 6 — V1

- **D:** Giá trị bản thân và cấp độ.
- **G:** Số chủ đạo.
- **H:** Kiến thức.
- AI phân tích Journal theo hạn mức gói.
- **M:** Admin Web.

> Các chức năng tính điểm, cấp độ và mở khóa nội dung cần có quy tắc nghiệp vụ được chốt trước khi triển khai.

## Giai đoạn 7 — V2

- **I:** Cửa hàng.
- **J:** Quà tặng.
- **L:** Cộng đồng.
- Thanh toán, đơn hàng, vận chuyển và các chức năng liên quan.

## Giai đoạn 8 — V3

- **K:** Radar kết nối.
- Phát hiện người dùng ở gần.
- Chế độ ẩn và bật/tắt.
- Kiểm soát quyền riêng tư và vị trí.

> Radar là module nên làm sau cùng vì liên quan đến dữ liệu vị trí và quyền riêng tư.

## Lộ trình Sprint đề xuất — chưa chốt

Đây là đề xuất mới nhất, cần được rà soát và xác nhận trước khi tạo kế hoạch Sprint chính thức.

| Sprint | Mục tiêu | Increment phải có |
|---|---|---|
| S0 | Foundation | App chạy, kết nối Supabase Dev (EP-01). |
| S1 | Design System + Backend Base | UI framework, migrations, RLS cơ bản (EP-02, EP-03). |
| S2 | Authentication + Profile | Người dùng đăng ký, đăng nhập, cập nhật hồ sơ (EP-04). |
| S3 | Skill Catalog | Xem danh sách kỹ năng, chi tiết kỹ năng (EP-05; SK-01, SK-05). |
| S4 | Skill Definition + Self-assessment | Chọn kỹ năng, xem định nghĩa/cấp độ/tiêu chí/rubric, tự đánh giá (EP-05, EP-06; SK-02–SK-04, SK-06). |
| S5 | Learning + Practice | Học, xem bài tập, ghi nhận thực hành (EP-07; SK-07–SK-08). |
| S6 | Evidence + Assessment | Nộp bằng chứng, review và trả kết quả (EP-06; SK-09–SK-10). |
| S7 | Achievement + History | Ghi nhận thành tích đã xác minh và lịch sử (EP-08; SK-11–SK-12). |
| S8 | Home + Discovery | Tổng hợp trải nghiệm chính (EP-09). |
| S9 | Journal + Integration | Journal và tích hợp các luồng (EP-10). |
| S10 | QA + Beta | MVP đủ điều kiện phát hành thử nghiệm (EP-15). |

Mỗi Sprint cần áp dụng nguyên tắc Vertical Slice: tạo Increment đã tích hợp và có thể kiểm chứng; bảng này không phải kế hoạch triển khai lần lượt từng lớp kỹ thuật.

## Điểm cần thống nhất trước khi lập Sprint

- `VISION.md` hiện xếp Đồng hồ tiền trong MVP, trong khi `specs/USE_CASE.md` xếp chức năng này sau MVP; Epic backlog mới đề xuất EP-11 ở mức P1. Cần thống nhất và đồng bộ phạm vi trước khi khóa MVP.
- Sprint S6 đề xuất review và trả kết quả; cần chốt người/role review và quy tắc chuyển trạng thái trước khi đặc tả Sprint này. `specs/SKILL_ENGINE.md` quy định kết quả tự đánh giá (`self_assessed`) phải tách biệt với kết quả đã xác minh (`verified`).
- Thứ tự tổng thể mới đặt Assessment & Evidence trước Learning & Practice, trong khi phân rã `SK-07`–`SK-10` và Sprint S5–S6 hiện đặt Learning & Practice trước Evidence & Assessment. Cần đối chiếu phụ thuộc thực tế (đặc biệt nộp bằng chứng thực hành) trước khi chốt thứ tự S5/S6.
