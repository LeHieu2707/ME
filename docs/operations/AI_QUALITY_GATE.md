# AI_QUALITY_GATE.md — Cổng Kiểm tra Chất lượng & Definition of Done

Nguyên tắc bất di bất dịch: **"Không coi câu 'đã hoàn thành' của AI là bằng chứng."** Mọi Increment hoặc Task chỉ được nghiệm thu khi vượt qua các cổng kiểm tra dưới đây.

---

## 1. Automated Verification Gate (Bắt buộc trước khi báo cáo)
Mọi thay đổi mã nguồn trong `ma-nguon/` hoặc cấu hình trong `giao-dien/` phải vượt qua:
1. **Định dạng & Phân tích tĩnh:**
   - `dart format --output=none --set-exit-if-changed .` đạt `0` lỗi.
   - `flutter analyze` đạt `0` errors và `0` warnings mới.
2. **Kiểm thử tự động:**
   - Toàn bộ Unit Test cho business rules (tính tiền, skill engine, validate YAML) chạy đạt (`PASS`).
   - Integration Test cho luồng dữ liệu chính chạy đạt (`PASS`).
   - **Cấm:** Tuyệt đối không được xóa test, comment test hoặc làm giả mock để ép trạng thái xanh.
3. **Kiểm tra cấu hình Giao diện (`giao-dien/`):**
   - Bộ đọc YAML báo lỗi rõ ràng nếu sai cú pháp/mã màu.
   - Kiểm tra hiển thị ở cả 2 chế độ `sang.yaml` / `toi.yaml` và mức hiệu ứng `0` (tắt chuyển động) đến `5`.
4. **Kiểm tra rò rỉ bảo mật:**
   - Quét diff đảm bảo không chứa API key, token, mật khẩu hoặc dữ liệu nhạy cảm hard-code.

---

## 2. Independent Quality Review (Kiểm tra chéo độc lập)
Trước khi chuyển task sang trạng thái hoàn thành, kích hoạt năng lực **Quality & Security** (tách biệt với ngữ cảnh viết code) để rà soát:
- **Phạm vi Diff:** Có file nào bị sửa ngoài phạm vi task mà không có lý do giải thích không?
- **Ranh giới Kiến trúc:** Widget UI có vô tình chứa logic tính toán hoặc gọi trực tiếp database không?
- **Trường hợp biên (Edge Cases):** Đã xử lý đủ 4 trạng thái màn hình (`Loading`, `Empty`, `Error`, `Success`) và trường hợp mất mạng chưa?

---

## 3. Definition of Done (DoD) cho mỗi hạng mục
Một hạng mục chỉ được đánh dấu `DONE` khi hội đủ các điều kiện:
- [ ] Đáp ứng 100% Acceptance Criteria trong `docs/product/specs/SPEC.md`.
- [ ] Vượt qua **Automated Verification Gate** (kèm log kết quả thực tế).
- [ ] Vượt qua **Independent Quality Review** (kèm tóm tắt Git diff).
- [ ] Không vi phạm `docs/operations/PERMISSION_POLICY.md`.
- [ ] Tài liệu liên quan (`HANDOFF.md`, `docs/architecture/DECISIONS.md` nếu có thay đổi kiến trúc) đã được cập nhật.
- [ ] Được Human Founder phê duyệt (nếu hạng mục thuộc Vùng Vàng/Đỏ hoặc là mốc nghiệm thu Sprint).