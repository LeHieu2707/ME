# AI_WORKFLOW.md — Quy trình Vận hành Discovery & Delivery Song song

Quy trình này áp dụng nhịp độ **Sprint linh hoạt** của Agile nhưng loại bỏ họp hành hình thức, tối ưu cho sự phối hợp giữa Con người và hệ thống AI Agent.

---

## 1. Hai luồng vận hành song song
- **Luồng Discovery (Product Intelligence + Design):** Liên tục làm rõ vấn đề người dùng, kiểm chứng giả thuyết trải nghiệm, chuẩn bị và tinh chỉnh `docs/product/PRODUCT_BACKLOG.md` cho các Sprint tiếp theo. *(Không yêu cầu nghiên cứu xong 100% sản phẩm mới được code).*
- **Luồng Delivery (Engineering + Quality + Operations):** Thực thi các hạng mục đã đủ rõ trong `docs/product/SPRINT.md` (nếu Sprint đang hoạt động) theo chu trình 8 bước khép kín để tạo ra Increment có thể kiểm chứng.

---

## 2. Chu trình thực thi Sprint 8 bước

### Bước 1: Sprint Planning (Con người + AI Orchestrator)
- Human Founder chọn Sprint Goal và chốt các hạng mục ưu tiên từ `docs/product/PRODUCT_BACKLOG.md`.
- AI làm rõ Acceptance Criteria, Data Contract và kiểm tra quyền hạn cần thiết.
- Chọn phạm vi theo **Vertical Slice**: một luồng chức năng có thể hoàn thiện, tích hợp và kiểm chứng trong Increment của Sprint.

### Bước 2: Preflight Check (Tự động)
- Kiểm tra `git status`, nhánh làm việc sạch sẽ.
- Xác nhận môi trường Flutter/Supabase dev hoạt động và nạp đúng ngữ cảnh Lớp 0 & Lớp 1.

### Bước 3: Execution (AI Engineering & Design)
- Orchestrator chia nhỏ task theo năng lực và giao việc.
- AI triển khai code theo cấu trúc `giao-dien/` và `ma-nguon/`, tự động cập nhật tiến độ.
- Triển khai từng lát chức năng xuyên suốt các lớp cần thiết (dữ liệu/nghiệp vụ/API, giao diện và kiểm thử); không làm xong toàn bộ một lớp kỹ thuật rồi mới bắt đầu lớp kế tiếp.
- Mỗi Sprint cần tạo ra một Increment đã tích hợp, có thể trải nghiệm hoặc kiểm chứng; chỉ xây phần nền tảng cần thiết để lát chức năng hoạt động.
- Dừng lại ngay lập tức để xin quyết định nếu chạm ranh giới `docs/operations/PERMISSION_POLICY.md`.

### Bước 4: Automated Verification (Tự động)
- Hệ thống tự động chạy `format`, `analyze`, `test` và `build` theo `docs/operations/AI_QUALITY_GATE.md`.
- Nếu lỗi, AI tự động phân tích log và thử sửa tối đa 2 lần trước khi báo cáo blocker.

### Bước 5: Independent Quality Review (Năng lực Quality & Security)
- Rà soát độc lập Git diff, kiểm tra ranh giới kiến trúc 3 lớp, chính sách RLS và các trạng thái biên của UI.

### Bước 6: Human Review & Approval (Con người)
- AI tổng hợp báo cáo ngắn gọn kèm **bằng chứng thực tế** (diff, test log, màn hình xem thử).
- Human Founder trải nghiệm trực tiếp, phê duyệt các thay đổi trọng yếu và xác nhận Increment.

### Bước 7: Release & Observe (Operations)
- Triển khai bản build/cập nhật theo chính sách được duyệt.
- Theo dõi log lỗi, hiệu năng trên thiết bị thực tế (đặc biệt máy yếu) và phản hồi người dùng.

### Bước 8: Sprint Review & Retrospective
- **Review:** Đối chiếu Increment thực tế với Sprint Goal; đưa các phát hiện mới ngược lại vào Discovery.
- **Retrospective:** Đánh giá các chỉ số AI Developer Experience (số lần AI bị chặn do thiếu ngữ cảnh, tỷ lệ code phải sửa lại) để tinh chỉnh ngay nội dung trong `AGENTS.md` hoặc `docs/architecture/ARCHITECTURE.md`.