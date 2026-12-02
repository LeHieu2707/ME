# SKILL_ENGINE_SPEC.md — Đặc tả Chi tiết Skill Engine (Dự án ME)

## 1. Mục tiêu
**Skill Engine** là năng lực lõi tạo khác biệt cho **ME**, giúp người dùng:
1. Khám phá danh mục kỹ năng và lộ trình phát triển theo cột mốc.
2. Hiểu rõ mức năng lực hiện tại và tiêu chuẩn cần đạt.
3. Học tập có định hướng và thực hành gắn với bối cảnh thực tế.
4. Nộp bằng chứng thực hành (evidence) và tự đánh giá minh bạch.
5. Theo dõi lịch sử đánh giá, phiên bản tiêu chuẩn và thành tích đã đạt mà không bị mất dữ liệu lịch sử.

---

## 2. Nguyên tắc bất biến của Skill Engine
1. **Định nghĩa rõ ràng:** Mỗi kỹ năng phải có mục tiêu, phạm vi và định nghĩa cụ thể.
2. **Tiêu chí đo lường được:** Mọi kỹ năng đều có tiêu chí đánh giá rõ ràng, tránh đánh giá cảm tính mơ hồ.
3. **Thang đo / Rubric minh bạch:** Tiêu chí phải có thang đo hoặc rubric công bố trước khi người dùng thực hiện.
4. **Bằng chứng phù hợp:** Hỗ trợ loại bằng chứng tương ứng với bản chất kỹ năng (ví dụ: video thực hành, liên kết/tệp đính kèm, mô tả kết quả).
5. **Điều kiện lên cấp rõ ràng:** Mỗi cấp độ có hành vi hoặc ngưỡng điều kiện đạt cụ thể (không giả định mọi kỹ năng đều dùng chung một ngưỡng mặc định).
6. **Học đi đôi với thực hành:** Có bài học/nội dung tham chiếu và bài tập thực hành đi kèm.
7. **Phân biệt Tự đánh giá vs. Đã xác minh:** Kết quả tự đánh giá (`self_assessed`) **không bao giờ** được hiển thị hoặc tính như đã được xác minh (`verified`).
8. **Gắn đúng phiên bản tiêu chuẩn:** Mỗi lần đánh giá (`skill_assessments`) phải lưu tham chiếu đúng `skill_version_id` đã áp dụng tại thời điểm đó.
9. **Không đồng nhất học xong với thành thạo:** Hoàn thành bài học/video không tự động đồng nghĩa với thành thạo kỹ năng.
10. **Bảo toàn lịch sử thành tích:** Thành tích (`skill_achievements`) đã được công nhận không bị xóa hoặc sửa đè chỉ vì có phiên bản tiêu chuẩn mới ra đời; lịch sử phải bất biến và có audit trail nếu cần điều chỉnh.

---

## 3. Vòng đời kỹ năng & Trạng thái (Skill Lifecycle)

```text
Discover
  → Self-assessment (self_assessed)
  → Learning (learning)
  → Practice (practicing)
  → Evidence submission (submitted)
  → Assessment / Review (under_review)
  → Outcome: verified | needs_improvement
  → Achievement (if passed) → Next level
```

### Danh sách trạng thái chuẩn
- `not_started`: Chưa bắt đầu.
- `self_assessed`: Đã thực hiện tự đánh giá ban đầu.
- `learning`: Đang học nội dung/bài học liên quan.
- `practicing`: Đang thực hành bài tập/nhiệm vụ thực tế.
- `submitted`: Đã nộp bằng chứng thực hành.
- `under_review`: Đang trong quá trình đánh giá/rà soát.
- `verified`: Đã đạt và được xác minh theo tiêu chí/phiên bản áp dụng.
- `needs_improvement`: Chưa đạt ngưỡng; có hướng dẫn cải thiện để thử lại.

*(Tên trạng thái cuối cùng khi triển khai schema/API phải được thống nhất và khóa trong `../../architecture/DECISIONS.md` trước khi viết code).*

---

## 4. Cấu trúc định nghĩa một Kỹ năng (Skill Specification)
Mỗi kỹ năng đưa vào hệ thống (đặc biệt bộ 5–10 kỹ năng đầu tiên cho MVP) cần có tối thiểu các thông tin sau:
- **Định danh & phân loại:** `slug` duy nhất, nhóm/danh mục kỹ năng (`category_id`), trạng thái vòng đời (`draft` / `published` / `retired`).
- **Phiên bản tiêu chuẩn (`skill_version`):** Số phiên bản (`version_number`), ngày hiệu lực (`effective_from`), tên và mô tả theo phiên bản.
- **Các cấp độ (`skill_levels`):** Thứ tự cấp (`level_number`), tiêu đề, mô tả, nhãn hình tượng/vai trò (`archetype_label`), tài nguyên minh họa (`illustration_asset_key`), ngưỡng đạt (`pass_threshold` nếu áp dụng).
- **Tiêu chí & Rubric (`skill_criteria`):** Mã tiêu chí (`code`), tên, mô tả, cách đo lường (`measurement_type`), loại bằng chứng yêu cầu (`evidence_type`), thang điểm/rubric.
- **Học & Thực hành (`learning_paths`, `lessons`, `exercises`):** Bài học/video gắn với kỹ năng và bài tập thực hành gắn với tiêu chí.

---

## 5. Mô hình dữ liệu & Toàn vẹn hệ thống (Tham chiếu kiến trúc)
- **Danh mục & Phiên bản:** `skills`, `skill_versions`, `skill_levels`, `skill_criteria`.
- **Đánh giá & Bằng chứng:** `skill_assessments`, `skill_evidence` (lưu `storage_key` hoặc tham chiếu ngoài; tệp bằng chứng đặt ở bucket riêng tư, truy cập qua signed URL có thời hạn và kiểm tra quyền/MIME/dung lượng phía server).
- **Thành tích:** `skill_achievements` (lưu `skill_version_id`, `skill_level_id`, `assessment_id`, `awarded_at`, `status`, `revocation_reason` nếu có quy trình chính thức).
- **Tính toàn vẹn & Bảo mật:** Mọi cập nhật trạng thái đánh giá, cấp thành tích hoặc cộng điểm liên quan phải chạy trong **PostgreSQL transaction** phía server, có **idempotency key** và bật **RLS** theo `auth.uid()` / vai trò được cấp quyền.

---

## 6. Tiêu chí nghiệm thu Skill Engine cho MVP
- Mỗi kỹ năng trong phạm vi MVP có định nghĩa, tiêu chí và thang đo/rubric rõ ràng.
- Người dùng có thể đi xuyên suốt luồng: khám phá → tự đánh giá → học/thực hành → nộp bằng chứng → ghi nhận kết quả & lịch sử thành tích.
- Trạng thái `self_assessed` và `verified` tách bạch rõ ràng trên cả dữ liệu và giao diện.
- Đánh giá gắn đúng `skill_version_id`; thành tích cũ không bị mất khi cập nhật phiên bản tiêu chuẩn.
- Giao diện hiển thị thành tích đã đạt trước các nội dung phát triển tiếp theo và xử lý đầy đủ trạng thái `Loading`, `Empty`, `Error`, `Success`.