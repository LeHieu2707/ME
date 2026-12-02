# 02 · Chức năng, Use Case và Quy tắc Nghiệp vụ (Dự án ME)

> **Phiên bản:** 1.1 · **Cập nhật:** 02/12/2026  
> **Nguyên tắc đồng bộ:** Tuân thủ `../VISION.md`, `../../architecture/ARCHITECTURE.md` và nhật ký quyết định (`../../architecture/DECISIONS.md` / `../../../HANDOFF.md`). Nếu có mâu thuẫn, ưu tiên các mục đã `[CHỐT]`.

---

## 1. Tác nhân hệ thống (Actors)
- **Người dùng (Fundamental / Plus / Pro / Expert):** Người sử dụng ứng dụng ME để phát triển kỹ năng, theo dõi tiến độ, ghi nhận giá trị và quản lý trải nghiệm.
- **Admin (Chủ dự án / Vận hành):** Quản trị người dùng, gói dịch vụ, cấp độ, kỹ năng, nội dung, sản phẩm, đơn quà, quảng cáo và báo cáo.
- **Hệ thống AI:** Hỗ trợ phân tích/phản hồi có kiểm soát (ví dụ: Journal theo hạn mức gói), hỗ trợ điều phối phát triển; **không tự quyết định nghiệp vụ, điểm số hay cấp chứng nhận chính thức**.
- **Nhãn hàng (Quảng cáo / Affiliate):** Cung cấp nội dung quảng cáo/affiliate hiển thị có điều kiện (chỉ khi có mạng, không phá vỡ trải nghiệm lõi).
- **Dịch vụ ngoài:** Đăng nhập (SĐT, Google, Facebook, TikTok), thanh toán In-App Purchase / cổng thanh toán nội địa, YouTube, dữ liệu chứng khoán/vốn hóa (nếu có), dịch vụ vận chuyển/lưu trữ media.

> **[CHỐT] Vai trò chuyên gia chấm bài đã bỏ.**

---

## 2. Danh sách chức năng & Phân kỳ (MVP vs. Sau MVP)

| Mã | Module | Mô tả | Offline | Giai đoạn | Ghi chú phạm vi |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **A** | **Tài khoản** | Đăng ký/đăng nhập (SĐT, Google, Facebook, TikTok); sửa hồ sơ (tên, tuổi, nghề, mục tiêu ngắn/dài hạn, avatar, ảnh bìa) | Xem hồ sơ: có | **MVP** | Chặn/luồng cơ bản cho onboarding MVP |
| **B** | **Thiết lập tài chính / ca làm** | Lịch làm mặc định; lương → giá trị/giờ; chi tiêu tháng + tự cộng 200–300k tiết kiệm | Có | **Sau MVP** | Chờ ưu tiên cùng Money Clock |
| **C** | **Đồng hồ tiền (Money Clock)** | Chấm công như task; tính giờ từ lúc vào ca; mỗi giờ tiền chuyển từ logo công ty sang avatar kèm thông báo; quy đổi vật phẩm (xe SH, VinFast, Porsche 911, điện thoại, laptop, nhà…); widget màn hình chính | Có | **Sau MVP** | Chuyển ra sau MVP theo định hướng tập trung Skill/Learning |
| **D** | **Giá trị bản thân & cấp độ** | Định giá, xếp cấp, hiển thị phổ biến của cấp, đánh giá lại mỗi tháng | Xem: có; tính lại: cần mạng | **V1** | Chưa tính là MVP cốt lõi |
| **E** | **Kỹ năng & nâng cấp** | Lộ trình theo cột mốc; danh sách kỹ năng cần có để lên cấp; bài học đóng gói + video YouTube nhúng; thực hành; tự đánh giá | Xem danh sách: có | **MVP** | Lõi khác biệt của MVP (xem `SKILL_ENGINE.md`) |
| **F** | **Journal** | Nhật ký cá nhân; AI phân tích để cộng điểm giá trị | Viết: có; AI: cần mạng | **MVP / V1** | **Journal cơ bản riêng tư thuộc MVP**; AI phân tích thuộc V1/có hạn mức gói |
| **G** | **Số chủ đạo** | Tính số chủ đạo, điểm mạnh/yếu, đường phát triển theo từng năm | Có (nội dung đóng gói) | **V1** | Luôn kèm ghi chú tự khám phá |
| **H** | **Kiến thức** | Chiến lược tiết kiệm thông minh; tự do tài chính; nội dung tăng thu nhập theo cấp | Cần mạng | **V1** | Tuân thủ quy tắc hiển thị theo cấp |
| **I** | **Cửa hàng** | Bán sản phẩm nâng cấp bản thân; sản phẩm cá nhân hóa | Cần mạng | **V2** | Sau V1 |
| **J** | **Quà tặng** | Quà bí ẩn miễn phí gửi trước các dịp đặc biệt | Cần mạng | **V2** | Cần kiểm soát ngân sách & chống gian lận |
| **K** | **Radar kết nối** | Phát hiện người dùng ME gần mình (bán kính khoảng một phòng 70 m²), gợi ý người giá trị cao hơn | Cần mạng | **V3** | Làm sau cùng, mặc định tắt, có chế độ ẩn |
| **L** | **Cộng đồng** | Nhóm chia sẻ kỹ năng nâng cao, nhóm riêng, kéo follow sang YouTube | Cần mạng | **V2** | Sau V1 |
| **M** | **Admin (Web)** | Quản lý người dùng, gói, cấp độ, kỹ năng, nội dung, sản phẩm, đơn quà, quảng cáo, báo cáo | – | **V1** | Quản trị vận hành và nội dung |

---

## 3. Các luồng hoạt động chính (Main Flows)

### 3.1. Onboarding MVP
1. Người dùng đăng ký hoặc đăng nhập.
2. Hoàn thiện hồ sơ cơ bản (ngắn gọn, cho phép bỏ qua một số trường và quay lại cập nhật sau).
3. Vào màn hình chính / khám phá (Today / Discovery).
*Lưu ý:* Thiết lập tài chính/ca làm và định giá thuộc luồng sau MVP / V1, **không** chặn onboarding MVP.

### 3.2. Luồng hằng ngày (MVP)
1. Mở ứng dụng (`Hôm nay` / `Khám phá`).
2. Chọn kỹ năng hoặc nội dung phù hợp.
3. Học bài / xem video hướng dẫn hoặc thực hành theo bài tập.
4. Ghi nhận tiến độ học/thực hành và viết Journal cơ bản (mặc định riêng tư).
*(Luồng Money Clock — nhắc chấm công, vào/ra ca, hiển thị tiền và tổng kết — chuyển ra sau MVP).*

### 3.3. Luồng kỹ năng & tự đánh giá (MVP)
1. Chọn một kỹ năng trong lộ trình/danh mục.
2. Học bài / xem video → thực hành ngoài đời thực.
3. Quay video hoặc nộp bằng chứng báo cáo thực hành.
4. Thực hiện **tự đánh giá** đối chiếu với tiêu chí/video mẫu → ghi nhận trạng thái và cập nhật điểm/tiến độ theo quy tắc (không nhầm lẫn tự đánh giá với xác minh chính thức).

### 3.4. Luồng hằng tháng (V1 / sau khi duyệt phạm vi)
1. Tổng hợp dữ liệu người dùng đã cho phép.
2. Cập nhật giá trị/cấp độ kèm giải thích và mở khóa nội dung theo quy tắc được duyệt. *(AI Journal không thuộc MVP).*

### 3.5. Luồng quà tặng (V2)
1. Hệ thống xác định người dùng đủ điều kiện theo dịp.
2. Xin xác nhận địa chỉ và đồng ý nhận quà (có cơ chế chống gian lận/tài khoản ảo).
3. Chuẩn bị / cá nhân hóa → gửi trước dịp → theo dõi trạng thái giao hàng.

---

## 4. Quy tắc nghiệp vụ cốt lõi (Business Rules)

1. **Giá trị / giờ** `[CHỐT, công thức tạm]`:
   $$\text{Giá trị/giờ} = \frac{\text{Lương tháng}}{\text{Số ngày làm} \times \text{Giờ làm/ngày}}$$
   Công thức phải hiển thị minh bạch cho người dùng.
2. **Số tiền tiết kiệm mục tiêu** `[CHỐT]`:
   $$\text{Mục tiêu tiết kiệm} = \text{Chi tiêu tháng} + (200.000\text{đ} \text{ đến } 300.000\text{đ})$$
3. **Tính tiền theo thời gian** `[ĐỀ XUẤT, kỹ thuật]`:
   Không chạy đồng hồ nền liên tục gây tốn pin; tính theo mốc thời gian:
   $$\text{Tiền ca} = (\text{Giờ hiện tại} - \text{Giờ vào ca}) \times \text{Giá/giờ}$$
4. **Vốn hóa công ty** `[CHỐT]`:
   Chỉ hiển thị khi công ty có số liệu thực tế, dưới dạng chú thích sau biểu tượng **i** cạnh tên công ty; ẩn biểu tượng **i** nếu không có dữ liệu.
5. **Nội dung theo cấp** `[CHỐT, cần xác nhận cách hiểu]`:
   Ở mỗi cấp, người dùng chỉ thấy nội dung về cách tăng thu nhập / tự do tài chính của nhóm cao hơn mình tối đa **2 bậc**; **không hiển thị trước nội dung cấp chưa đạt**, kể cả dạng khóa mờ.
6. **Điểm giá trị & Không hao hụt kỹ năng** `[CHỐT]` / `[ĐỀ XUẤT]`:
   Điểm giá trị tăng khi luyện tập, hoàn thành kỹ năng, hoặc viết journal đạt điều kiện. **Không có hao hụt kỹ năng** `[CHỐT]`. Đánh giá lại hằng tháng chỉ điều chỉnh theo dữ liệu mới, không phạt `[ĐỀ XUẤT]`.
7. **Giao diện & Hiệu ứng** `[CHỐT]`:
   Hỗ trợ chế độ **Sáng / Tối / Theo thiết bị** và mức hiệu ứng **0 đến 5** (tôn trọng cài đặt giảm chuyển động của hệ điều hành và tối ưu cho thiết bị cấu hình yếu).
8. **Số chủ đạo & Năm cá nhân** `[ĐỀ XUẤT công thức]`:
   - **Số chủ đạo** (thần số học Pythagoras): rút gọn tổng `ngày + tháng + năm sinh` về `1–9`, giữ nguyên các số chủ đạo `11`, `22`, `33`.
   - **Năm cá nhân**: rút gọn tổng `ngày + tháng sinh + năm hiện tại`.
   - Nội dung phân tích do đội ngũ biên soạn với AI hỗ trợ; **luôn gắn nhãn** là công cụ tham khảo / tự khám phá, không phải kết luận khoa học.