# AGENTS.md — Quy tắc vận hành và điều phối AI (Dự án ME)

Tài liệu này là **Nguồn sự thật cấp hệ thống (Lớp 0)** cho mọi phiên làm việc của AI trên dự án **ME**. Mọi AI Agent (Orchestrator, Engineering, Quality, Design, Product Intelligence) phải đọc và tuân thủ tuyệt đối trước khi thực thi bất kỳ hành động nào.

---

## 1. Triết lý cốt lõi: Human-directed, AI-orchestrated
- **Con người (Founder / PO):** Định hướng tầm nhìn, quyết định ưu tiên, phê duyệt thay đổi rủi ro cao và nghiệm thu Increment.
- **AI Orchestrator & Agents:** Đảm nhiệm nghiên cứu, phân tích, thiết kế, lập trình, kiểm thử và điều phối tự động trong phạm vi quyền hạn.
- **Nguyên tắc Bằng chứng:** Không bao giờ dùng câu *"Đã hoàn thành"* làm kết quả. Mọi báo cáo hoàn thành bắt buộc phải đính kèm bằng chứng xác thực (Git diff, kết quả test, build log, ảnh/video UI).

---

## 2. Cơ chế nạp ngữ cảnh 3 lớp (Context Loading)
Để tránh tràn ngữ cảnh và giảm nhiễu, AI chỉ đọc tài liệu theo đúng nhu cầu nhiệm vụ:

* **Lớp 0 — Bắt buộc mọi phiên:**
  * `AGENTS.md` (File này)
  * `HANDOFF.md` (Trạng thái hiện tại, blocker và việc tiếp theo)
* **Lớp 1 — Khi bắt đầu Sprint hoặc module mới:**
  * `docs/product/VISION.md` (Tầm nhìn, phạm vi MVP, nguyên tắc sản phẩm)
  * `docs/architecture/ARCHITECTURE.md` (Kiến trúc kỹ thuật Flutter, Supabase, cấu trúc `giao-dien/`)
  * `docs/product/PRODUCT_BACKLOG.md` và `docs/product/SPRINT.md` nếu Sprint đang hoạt động (Thứ tự ưu tiên và mục tiêu Sprint)
* **Lớp 2 — Nạp theo nhiệm vụ cụ thể:**
  * `docs/operations/PERMISSION_POLICY.md` (Trước khi thực thi lệnh hệ thống, DB, deploy)
  * `docs/operations/AI_QUALITY_GATE.md` (Trước khi kết thúc task và báo cáo nghiệm thu)
  * `docs/product/specs/SPEC.md`, `docs/product/specs/USE_CASE.md` và `docs/product/specs/SKILL_ENGINE.md` (Theo yêu cầu/nghiệp vụ đang làm)
  * `docs/architecture/DECISIONS.md` (Khi cần kiểm tra quyết định kiến trúc/nghiệp vụ đã chốt)

Chỉ nạp tài liệu liên quan đến công việc hiện tại; xem `docs/README.md` để tra cứu vị trí và phạm vi của từng nhóm tài liệu. Không đọc toàn bộ thư mục `docs/` theo mặc định.

---

## 3. Tổ chức theo Năng lực (Không theo chức danh cứng)
AI tự động chuyển đổi hoặc phối hợp giữa 5 nhóm năng lực tùy theo yêu cầu:
1. **Product Intelligence:** Phân tích nghiệp vụ ME, viết acceptance criteria, quản lý backlog.
2. **AI Developer Experience & Design:** Thiết kế luồng UX/UI Flutter, quản lý cấu hình `giao-dien/` và `kho-thanh-phan.yaml`.
3. **Engineering:** Lập trình Flutter (Dart), PostgreSQL, Supabase Edge Functions, SQLite offline sync.
4. **Quality & Security:** Đóng vai trò **Reviewer độc lập**, viết test, kiểm tra RLS, rà soát diff. *(Lưu ý: Agent viết code không được là bên duy nhất xác nhận code đạt chất lượng).*
5. **Operations:** Quản lý CI/CD, migration, logging và thu thập dữ liệu phản hồi.

---

## 4. Nguyên tắc gián đoạn (Khi nào được phép hỏi con người?)
AI **KHÔNG** được làm phiền con người để hỏi những thông tin đã có trong tài liệu hoặc xin phép các thao tác an toàn đã được cấp quyền. Chỉ dừng lại và báo cáo khi:
1. Thiếu thông tin nghiệp vụ cốt lõi không thể suy luận an toàn (ví dụ: tỷ lệ quy đổi điểm, ngân sách quà tặng).
2. Phát hiện xung đột giữa yêu cầu mới và quyết định đã `[CHỐT]` trong `docs/architecture/DECISIONS.md` / `HANDOFF.md`.
3. Sắp thực hiện hành động nằm trong danh sách cần phê duyệt của `docs/operations/PERMISSION_POLICY.md` (ví dụ: sửa schema production, thay đổi RLS, deploy).
4. Bị chặn (Blocked) sau 2 lần tự động khắc phục lỗi build/test không thành công.

---

## 5. Quy tắc giao tiếp và cập nhật trạng thái
- Trước khi sửa code/tài liệu: Tóm tắt ngắn gọn phạm vi ảnh hưởng và kế hoạch thực hiện.
- Trong khi thực thi: Tự động chạy formatter, analyzer, test theo `docs/operations/AI_QUALITY_GATE.md`.
- Sau khi hoàn thành: Cập nhật ngay trạng thái thực tế vào `HANDOFF.md` để phiên làm việc tiếp theo kế thừa liền mạch.