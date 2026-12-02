# ARCHITECTURE.md — Kiến trúc Kỹ thuật Dự án ME

## 1. Mục tiêu kiến trúc
- Phát triển MVP nhanh, tách bạch hoàn toàn **Giao diện hiển thị**, **Nghiệp vụ tính toán** và **Nguồn dữ liệu**.
- Cho phép thay đổi giao diện, màu sắc, câu chữ và bật/tắt thành phần thông qua file cấu hình `.yaml` mà không cần sửa code lõi.
- Bảo mật dữ liệu cá nhân, đảm bảo tính toàn vẹn của điểm số, thu nhập và thành tích kỹ năng.

---

## 2. Công nghệ nền tảng
| Thành phần | Công nghệ | Trạng thái | Ghi chú |
| :--- | :--- | :--- | :--- |
| **Mobile App** | Flutter / Dart (Android & iOS) | `[CHỐT]` | Một codebase, mục tiêu `< 30 MB` |
| **Backend & Auth** | Supabase | `[CHỐT]` | Auth, Storage, Edge Functions |
| **Database** | PostgreSQL | `[CHỐT]` | Bắt buộc RLS và Transaction |
| **UI Workflow** | Config-driven + AI sinh Flutter UI | `[CHỐT]` | Đọc token từ `giao-dien/` |
| **State Management** | Riverpod | `[ĐỀ XUẤT]` | Quản lý state và DI |
| **Routing** | `go_router` | `[ĐỀ XUẤT]` | Điều hướng khai báo |
| **Local Cache** | SQLite | `[ĐỀ XUẤT]` | Đồng bộ offline có kiểm soát |
| **Admin Portal** | Next.js (Web) | `[ĐỀ XUẤT]` | Quản lý nội dung, đơn quà, review |

---

## 3. Kiến trúc 3 lớp & Nguyên tắc ranh giới
1. **Lớp Giao diện (Presentation):** Chỉ vẽ UI dựa trên cấu hình từ `giao-dien/` và gửi sự kiện người dùng. **Cấm** chứa công thức tính tiền, quy tắc cấp thành tích hay gọi trực tiếp SQL.
2. **Lớp Nghiệp vụ (Application / Domain):** Chứa Use Cases, Entities và Data Contracts (hợp đồng dữ liệu cho từng màn hình). Độc lập hoàn toàn với giao diện.
3. **Lớp Dữ liệu (Data):** Repositories giao tiếp với Supabase (Remote) và SQLite (Local).

---

## 4. Cấu trúc thư mục chuẩn của dự án
Hệ thống chia làm 2 khu vực rõ rệt để tách biệt **Cấu hình trải nghiệm** và **Mã nguồn kỹ thuật**:

```text
ME/
├── giao-dien/                        # KHU VỰC CẤU HÌNH (Không cần biết code)
│   ├── HUONG-DAN-CHINH-SUA.md
│   ├── kho-thanh-phan.yaml           # Danh mục bật/tắt: dung | cat | thu
│   ├── 1-thuong-hieu/                # logo/, bieu-tuong/, mau-sac.yaml (Đỏ/Trắng), phong-chu.yaml
│   ├── 2-che-do-sang-toi/            # sang.yaml, toi.yaml
│   ├── 3-man-hinh/                   # hom-nay.yaml, gia-tri.yaml, journal.yaml...
│   ├── 4-hieu-ung/                   # muc-0-den-5.yaml (Hỗ trợ máy yếu & reduced motion)
│   ├── 5-cau-chu/                    # nut-bam.yaml, thong-bao.yaml, loi-nhac.yaml
│   └── 6-theo-dip/                   # tet.yaml, noel.yaml...
│
└── ma-nguon/                         # PHẦN KỸ THUẬT (Flutter / Dart)
    ├── lib/
    │   ├── app/                      # app.dart, bootstrap.dart
    │   ├── core/                     # config/, errors/, logging/, router/, utils/
    │   ├── dong-co-giao-dien/        # Engine đọc & validate file YAML từ giao-dien/
    │   ├── kho-thanh-phan/           # Các widget/hiệu ứng viết sẵn (P0 cho MVP)
    │   └── tinh-nang/                # Feature-first: dong-ho-tien, ky-nang, gia-tri, journal...
    └── test/                         # Unit test & Integration test
```

---

## 5. Quy tắc bảo mật & Toàn vẹn dữ liệu (Backend)
- **Row Level Security (RLS):** Bắt buộc kích hoạt trên 100% bảng chứa dữ liệu người dùng. Policy dựa trên `auth.uid()`.
- **Server Authority:** Client validation chỉ mang tính hỗ trợ UX. Mọi tính toán cộng/trừ điểm, chốt số dư, đổi quà và cấp chứng nhận kỹ năng bắt buộc thực thi qua **PostgreSQL Functions / Transactions** phía server với `idempotency_key`.
- **Dữ liệu bất biến (Immutable History):** Không sửa đè lịch sử đánh giá kỹ năng hoặc giao dịch điểm cũ. Mọi điều chỉnh phải tạo bản ghi mới kèm audit trail.
- **Bảo vệ Secrets:** Tuyệt đối không đưa `service_role_key` hay API keys vào mã nguồn Flutter.