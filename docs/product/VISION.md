# VISION.md — Tầm nhìn & Nguyên tắc Sản phẩm ME

## 1. Tầm nhìn (Product Vision)
**ME** là ứng dụng đồng hành phát triển bản thân, giúp mỗi cá nhân **nắm chắc giá trị thực tế của bản thân** và **tự tin hơn với giá trị mình đang có** thông qua việc đo lường năng lực, tích lũy kỹ năng, thực hành thực tế và quy đổi nỗ lực thành giá trị hữu hình.

---

## 2. Vấn đề cốt lõi cần giải quyết
1. **Mơ hồ về năng lực bản thân:** Nhiều người làm việc và học tập chăm chỉ nhưng không đo lường được mình đang giỏi ở mức nào và giá trị thị trường của mình ra sao.
2. **Thiếu động lực tức thời:** Quá trình phát triển kỹ năng thường dài hạn, khó thấy kết quả ngay dẫn đến bỏ cuộc giữa chừng.
3. **Thiếu bằng chứng năng lực đáng tin cậy:** Khó chứng minh kỹ năng thực tế với nhà tuyển dụng hoặc khách hàng nếu không có lịch sử thực hành được xác minh.

---

## 3. Giá trị cốt lõi mang lại cho người dùng
- **Định lượng giá trị theo thời gian thực:** Biến giờ làm việc, học tập và thực hành thành con số giá trị/thu nhập trực quan (đồng hồ tiền, vốn hóa cá nhân).
- **Hệ thống hóa kỹ năng & bằng chứng (Skill Engine):** Đánh giá cấp độ kỹ năng dựa trên thực hành và bằng chứng thực tế được lưu giữ bất biến.
- **Trải nghiệm giàu cảm xúc & cá nhân hóa:** Giao diện tinh gọn, phản hồi tích cực (hiệu ứng đồng xu, chuỗi ngày liên tiếp), tôn trọng trải nghiệm trên mọi thiết bị.

---

## 4. Nguyên tắc thiết kế sản phẩm
1. **Trực quan & Tức thời:** Mọi nỗ lực đều tạo ra phản hồi rõ ràng ngay trên màn hình chính (`Hôm nay`).
2. **Trung thực & Bất biến:** Dữ liệu thành tích, giao dịch điểm và lịch sử đánh giá kỹ năng là tài sản uy tín của người dùng — không bao giờ bị sửa đổi tùy tiện.
3. **Linh hoạt theo ngữ cảnh:** Giao diện, câu chữ và mức độ hiệu ứng (mức 0 đến 5) có thể tùy biến nhanh theo dịp lễ hoặc cấu hình thiết bị mà không làm nặng ứng dụng.
4. **Offline-first có kiểm soát:** Cho phép ghi nhận thao tác cơ bản khi mất mạng, nhưng các xác nhận giá trị/thành tích chính thức luôn được đồng bộ và xác thực bởi máy chủ.

---

## 5. Phạm vi MVP & Những thứ KHÔNG làm trong giai đoạn đầu
### Phạm vi MVP (Ưu tiên triển khai)
- Xác thực người dùng & Hồ sơ cá nhân cơ bản.
- Màn hình `Hôm nay`: Đồng hồ tính giá trị ca làm/thực hành, theo dõi tiến độ mục tiêu.
- Core Skill Engine: Danh mục kỹ năng, ghi nhận thực hành và nộp bằng chứng cơ bản.
- Journal & Lịch sử giá trị cá nhân.
- Kiến trúc giao diện cấu hình động (`giao-dien/` + `kho-thanh-phan.yaml` mức P0).

### Phạm vi KHÔNG làm trong MVP (Out of Scope)
- Mạng xã hội phức tạp hoặc tính năng chat thời gian thực giữa người dùng.
- Radar kết nối Bluetooth Low Energy (để dành cho giai đoạn sau khi ổn định lõi).
- Tự động viết sẵn toàn bộ hiệu ứng P2 gây phình dung lượng app (`> 30 MB`).
- AI tự động chấm điểm và cấp chứng chỉ chính thức mà không có quy tắc xác minh từ server.