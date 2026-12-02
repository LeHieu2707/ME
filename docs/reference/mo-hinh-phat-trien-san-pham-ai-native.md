# Mô hình phát triển sản phẩm AI-native

## 1. Tầm nhìn

Mô hình phát triển sản phẩm trong thời đại AI nên chuyển từ cách tổ chức
dựa trên nhiều vị trí nhân sự, bàn giao tuần tự và quản lý thủ công sang
một hệ thống trong đó:

-   Con người định hướng sản phẩm, đặt ưu tiên và chịu trách nhiệm về
    quyết định.
-   AI đảm nhiệm phần lớn công việc nghiên cứu, phân tích, thiết kế, lập
    trình, kiểm thử và vận hành trong phạm vi được giao.
-   Một lớp điều phối quản lý Agent, ngữ cảnh, quyền hạn, tiến độ và
    luồng công việc.
-   Các hệ thống tự động kiểm chứng kết quả bằng test, build, review,
    giám sát và bằng chứng thực tế.
-   Trải nghiệm của cả người dùng cuối lẫn người phát triển cùng AI được
    đo lường và cải tiến liên tục.

Tên gọi định hướng:

**Human-directed, AI-orchestrated Product Development**\
Con người định hướng, AI thực thi và điều phối, hệ thống tự kiểm chứng,
con người quyết định những vấn đề quan trọng.

Mục tiêu không đơn thuần là làm cho AI code nhanh hơn. Mục tiêu là tạo
ra sản phẩm đúng hơn, có giá trị hơn, ít tiêu tốn sự chú ý của con người
hơn, dễ kiểm chứng hơn và liên tục cải thiện trải nghiệm.

------------------------------------------------------------------------

## 2. Nguyên tắc thiết kế

1.  **Giữ nguyên tắc tốt, bỏ hình thức không tạo giá trị.** Giữ tư duy
    Agile, phản hồi nhanh, ưu tiên giá trị và cải tiến liên tục; giảm
    họp, báo cáo và thủ tục thủ công.
2.  **Tổ chức theo năng lực, không theo chức danh cứng.** Không cần một
    Agent riêng cho từng chức danh truyền thống. Một Agent có thể đảm
    nhiệm nhiều năng lực; chỉ tách Agent khi cần song song hóa, chuyên
    môn sâu hoặc đánh giá độc lập.
3.  **Tự chủ có giới hạn.** AI được tự thực hiện các thao tác an toàn đã
    được cấp quyền; phải dừng để xin duyệt khi vượt phạm vi hoặc có rủi
    ro đáng kể.
4.  **Bằng chứng thay cho lời khẳng định.** Không coi câu "đã hoàn
    thành" là bằng chứng. Cần có diff, test result, build result, tiêu
    chí nghiệm thu và trạng thái triển khai.
5.  **Discovery và Delivery diễn ra song song.** Không cần nghiên cứu
    xong toàn bộ sản phẩm mới bắt đầu phát triển. Tuy nhiên, mỗi hạng
    mục đưa vào thực hiện phải đủ rõ để có thể triển khai và kiểm chứng.
6.  **Con người giữ trách nhiệm cuối cùng.** AI có thể đề xuất và thực
    thi, nhưng con người chịu trách nhiệm về chiến lược, ưu tiên, rủi ro
    và quyết định quan trọng.
7.  **Không tạo thêm bộ máy AI phức tạp nếu không cần thiết.** Chỉ thêm
    Agent, vai trò, tài liệu hoặc quy trình khi chúng giải quyết một vấn
    đề thực tế.

------------------------------------------------------------------------

## 3. Những thành phần nên giữ lại từ Agile và Scrum

  -----------------------------------------------------------------------
  Thành phần                          Vai trò trong mô hình AI-native
  ----------------------------------- -----------------------------------
  Product Vision                      Xác định sản phẩm đang giải quyết
                                      vấn đề gì, cho ai và vì sao

  Product Discovery                   Hiểu người dùng, vấn đề, thị trường
                                      và kiểm chứng giải pháp

  Product Backlog                     Quản lý các cơ hội, yêu cầu, tính
                                      năng và thứ tự ưu tiên

  Sprint / Iteration                  Tạo nhịp làm việc, giới hạn phạm vi
                                      và tạo Increment có thể kiểm chứng

  Sprint Planning                     Thống nhất mục tiêu, phạm vi và
                                      cách tiếp cận

  Review                              Kiểm tra Increment thực tế và thu
                                      thập phản hồi

  Retrospective                       Cải tiến cách phối hợp giữa con
                                      người, Agent và hệ thống

  Testing & Quality Gate              Kiểm chứng chất lượng, không mặc
                                      định code do AI tạo ra là đúng

  Human accountability                Duy trì trách nhiệm của con người
                                      với quyết định và kết quả
  -----------------------------------------------------------------------

### Hiểu đúng về Sprint

Sprint không chỉ là giai đoạn lập trình. Sprint là một khoảng thời gian
cố định để tạo ra một Increment có giá trị, có thể bao gồm:

-   Làm rõ yêu cầu và quy tắc nghiệp vụ.
-   Thiết kế trải nghiệm và giải pháp kỹ thuật.
-   Phát triển frontend, backend và tích hợp.
-   Viết và chạy kiểm thử.
-   Rà soát chất lượng, bảo mật và khả năng vận hành.
-   Tích hợp và chuẩn bị phát hành.

Discovery có thể tiếp tục trong khi Delivery đang thực hiện Sprint.
Không có yêu cầu rằng mọi nghiên cứu của toàn bộ sản phẩm phải hoàn tất
trước Sprint đầu tiên. Product Backlog Item được chọn cần được làm rõ đủ
mức để nhóm có thể thực hiện.

------------------------------------------------------------------------

## 4. Những thay đổi chính trong thời đại AI

### 4.1. Từ quản lý nhân sự sang quản lý năng lực AI

Mô hình truyền thống thường có các vị trí riêng như Product Manager,
Business Analyst, UX Designer, Developer, Tester và DevOps.

Trong mô hình AI-native, không nhất thiết phải tạo một Agent cho mỗi
chức danh. Thay vào đó, tổ chức hệ thống theo các nhóm năng lực:

-   Product Intelligence.
-   AI Developer Experience & Design.
-   Engineering.
-   Quality & Security.
-   Operations.

Một Agent có thể đảm nhiệm nhiều nhiệm vụ. Có thể dùng Agent chuyên biệt
hoặc Agent độc lập để phản biện khi công việc cần chuyên môn sâu, xử lý
song song hoặc kiểm tra chéo.

### 4.2. Từ quy trình tuần tự sang Discovery và Delivery song song

**Discovery** tập trung vào việc tìm hiểu điều gì nên xây dựng và tại
sao:

-   Nghiên cứu người dùng và thị trường.
-   Xác định vấn đề và cơ hội.
-   Phân tích nghiệp vụ.
-   Khám phá và kiểm chứng giải pháp.
-   Xây dựng, sắp xếp ưu tiên Product Backlog.

**Delivery** tập trung vào việc xây dựng, kiểm chứng và đưa sản phẩm đến
người dùng:

-   Lập kế hoạch Sprint.
-   Phân tích chi tiết hạng mục.
-   Thiết kế UX/UI và kiến trúc.
-   Phát triển.
-   Kiểm thử và review.
-   Tích hợp, phát hành và theo dõi.

Hai luồng liên tục trao đổi thông tin. Discovery chuẩn bị và kiểm chứng
những cơ hội tiếp theo; Delivery phản hồi bằng dữ liệu sử dụng, chất
lượng và giới hạn kỹ thuật thực tế.

### 4.3. Từ cập nhật thủ công sang điều phối và báo cáo tự động

AI và hệ thống tự động có thể:

-   Phân tích, chia nhỏ và đề xuất thứ tự công việc.
-   Theo dõi trạng thái task và phụ thuộc.
-   Chạy test, lint, type check và build.
-   Phát hiện lỗi và thử khắc phục trong phạm vi cho phép.
-   Cập nhật backlog, tài liệu và handoff.
-   Tạo báo cáo Sprint kèm bằng chứng.
-   Báo động khi bị chặn, có xung đột hoặc cần quyết định của con người.

Con người không nên phải liên tục hỏi Agent đang làm gì. Hệ thống cần
chủ động hiển thị tiến độ có ý nghĩa, kết quả đã xác minh, vấn đề đang
gặp và quyết định cần con người xử lý.

### 4.4. Từ xin phép từng hành động sang quản lý quyền hạn theo rủi ro

Thiết lập chính sách quyền rõ ràng, giới hạn theo workspace, môi trường,
loại lệnh và mức độ rủi ro.

**Có thể tự động cho phép trong workspace được kiểm soát:**

-   Đọc và tìm kiếm file dự án.
-   Tạo hoặc sửa file trong các thư mục được chỉ định.
-   Chạy unit test, lint, type check và build.
-   Xem Git diff và trạng thái repository.
-   Cập nhật tài liệu và trạng thái task.
-   Chạy các lệnh đã được allowlist.

**Cần yêu cầu phê duyệt hoặc kiểm soát tăng cường:**

-   Xóa dữ liệu hoặc file quan trọng.
-   Truy cập secrets, thông tin xác thực hoặc dữ liệu nhạy cảm.
-   Thay đổi database production.
-   Triển khai production.
-   Phát sinh chi phí đáng kể.
-   Thay đổi kiến trúc hoặc phạm vi sản phẩm quan trọng.
-   Thực hiện hành động ngoài phạm vi quyền đã cấp.

Không cấp quyền vô hạn chỉ để giảm số lần hỏi. Phải dùng cơ chế quyền
hạn chính thức của môi trường Agent, allowlist và chính sách thực thi an
toàn.

------------------------------------------------------------------------

## 5. Cấu trúc tổ chức AI-native đề xuất

### 5.1. Human Founder / Product Owner

Con người giữ các trách nhiệm:

-   Xác định tầm nhìn và chiến lược sản phẩm.
-   Chọn vấn đề và nhóm người dùng cần phục vụ.
-   Quyết định thứ tự ưu tiên.
-   Phê duyệt các thay đổi quan trọng và hành động rủi ro cao.
-   Đánh giá kết quả và chấp nhận Increment.
-   Chịu trách nhiệm cuối cùng về sản phẩm.

Con người không nên trở thành người chuyển tiếp task, cập nhật trạng
thái hoặc cấp phép lặp đi lặp lại cho các thao tác an toàn đã được
duyệt.

### 5.2. AI Orchestrator

Lớp điều phối trung tâm chịu trách nhiệm:

-   Nhận mục tiêu và phạm vi công việc.
-   Chọn năng lực hoặc Agent phù hợp.
-   Chia nhỏ và điều phối nhiệm vụ.
-   Quản lý ngữ cảnh, tài liệu và trạng thái giữa các phiên.
-   Kiểm tra quyền hạn trước khi thực thi.
-   Theo dõi tiến độ, phụ thuộc và điểm nghẽn.
-   Kích hoạt các quality gate.
-   Tổng hợp bằng chứng và báo cáo.
-   Chuyển vấn đề lên con người khi vượt thẩm quyền.

Orchestrator không nên chỉ là một chatbot phân công việc. Nó cần quản lý
được trạng thái công việc và quy trình thực thi thực tế.

### 5.3. Các nhóm năng lực

#### A. Product Intelligence

Kết hợp các năng lực Product Owner, Business Analyst, Product Research
và Product Strategy:

-   Nghiên cứu thị trường, đối thủ và xu hướng.
-   Nghiên cứu người dùng và nhu cầu.
-   Phân tích vấn đề, nghiệp vụ và quy trình.
-   Xây dựng Product Vision và mục tiêu.
-   Viết yêu cầu, business rules và acceptance criteria.
-   Quản lý và ưu tiên Product Backlog.
-   Đánh giá cơ hội và kết quả sản phẩm.

#### B. AI Developer Experience & Design

Tập trung vào trải nghiệm của người dùng cuối và trải nghiệm của người
phát triển khi làm việc cùng AI. Hai phạm vi này có liên quan nhưng
không đồng nhất; cần phân biệt rõ đối tượng nghiên cứu và chỉ số đánh
giá.

Năng lực gồm:

-   UX Research: phỏng vấn, khảo sát, quan sát hành vi và phân tích phản
    hồi.
-   UX/UI Design: thiết kế luồng, giao diện và tương tác.
-   AI Interaction Design: thiết kế cách con người giao tiếp và cộng tác
    với Agent.
-   Developer Experience: cải thiện công cụ, quy trình, phản hồi và môi
    trường phát triển.
-   Journey Mapping: lập bản đồ hành trình và xác định điểm đau.
-   Experimentation: thử nghiệm giải pháp và đo lường hiệu quả.
-   Experience Optimization: cải tiến liên tục khả năng sử dụng, sự tin
    tưởng, mức độ hài lòng và khả năng quay lại.

Nguyên tắc nghiên cứu: không được trình bày giả định của AI như phản hồi
thực tế của người dùng. Mỗi kết luận nghiên cứu cần ghi rõ nguồn, thời
điểm, nhóm người tham gia và phương pháp.

#### C. Engineering

Kết hợp các năng lực kỹ thuật:

-   Kiến trúc hệ thống và lựa chọn công nghệ.
-   Thiết kế database và data model.
-   Frontend và backend.
-   API và tích hợp hệ thống.
-   Phát triển tính năng và sửa lỗi.
-   Refactoring và tối ưu hiệu năng.
-   Quản lý code, cấu trúc dự án và tiêu chuẩn kỹ thuật.

#### D. Quality & Security

Có thể dùng Agent độc lập với Agent viết code để giảm nguy cơ tự kiểm
tra chính sản phẩm của mình.

Nhiệm vụ:

-   Thiết kế chiến lược kiểm thử.
-   Unit, integration, end-to-end và regression testing.
-   Kiểm tra acceptance criteria.
-   Code review và phân tích diff.
-   Kiểm tra bảo mật, quyền truy cập và dữ liệu.
-   Đánh giá hiệu năng và độ ổn định.
-   Xác nhận Definition of Done.
-   Báo cáo lỗi, rủi ro và bằng chứng kiểm chứng.

#### E. Operations

Phụ trách vòng đời sau khi phát triển:

-   CI/CD và triển khai.
-   Quản lý môi trường.
-   Monitoring, logging và alerting.
-   Sao lưu và khôi phục.
-   Quản lý cấu hình và secrets.
-   Theo dõi chi phí và hiệu năng vận hành.
-   Xử lý sự cố và bảo trì.
-   Thu thập dữ liệu sử dụng để phản hồi cho Discovery.

### 5.4. Nguyên tắc tổ chức Agent

-   Không tạo Agent riêng chỉ vì có một chức danh tương ứng trong mô
    hình truyền thống.
-   Gộp nhiệm vụ khi chúng dùng chung ngữ cảnh và không cần kiểm tra độc
    lập.
-   Tách Agent khi cần chạy song song, có chuyên môn khác biệt hoặc cần
    đánh giá chéo.
-   Agent tạo code không nên là bên duy nhất xác nhận code đạt chất
    lượng.
-   Quyền hạn phải theo nguyên tắc tối thiểu cần thiết.
-   Mọi nhiệm vụ phải có đầu ra, tiêu chí nghiệm thu và trạng thái rõ
    ràng.

------------------------------------------------------------------------

## 6. Quy trình vận hành sản phẩm

### 6.1. Product Discovery

1.  Thu thập tín hiệu từ người dùng, thị trường, dữ liệu và hỗ trợ khách
    hàng.
2.  Xác định vấn đề và nhóm người dùng mục tiêu.
3.  Phân tích nguyên nhân, nhu cầu và bối cảnh.
4.  Đề xuất các hướng giải pháp.
5.  Kiểm chứng giả thuyết bằng phỏng vấn, khảo sát, prototype hoặc thử
    nghiệm.
6.  Đánh giá giá trị, chi phí, rủi ro và độ khả thi.
7.  Cập nhật Product Backlog và thứ tự ưu tiên.

### 6.2. Product Delivery theo Sprint

**Bước 1 --- Sprint Planning**

-   Xác định Sprint Goal.
-   Chọn các hạng mục đủ rõ từ Product Backlog.
-   Làm rõ phạm vi, phụ thuộc và tiêu chí nghiệm thu.
-   Xác định cách triển khai và kiểm chứng.
-   Kiểm tra môi trường, công cụ và quyền hạn.

**Bước 2 --- Preflight**

-   Kiểm tra Git status và các thay đổi đang tồn tại.
-   Kiểm tra dependencies và môi trường.
-   Kiểm tra lệnh test, lint và build.
-   Kiểm tra quyền truy cập cần thiết.
-   Xác nhận tài liệu và ngữ cảnh liên quan.

**Bước 3 --- Execution**

-   Orchestrator phân công nhiệm vụ.
-   Agent phân tích, thiết kế và triển khai.
-   Tự cập nhật trạng thái và handoff.
-   Báo lên con người khi thiếu quyết định quan trọng hoặc vượt quyền.
-   Discovery tiếp tục nghiên cứu những hạng mục tương lai.

**Bước 4 --- Automated Verification**

-   Chạy test.
-   Chạy lint và type check.
-   Chạy build.
-   Kiểm tra acceptance criteria.
-   Xem Git diff và phạm vi thay đổi.
-   Kiểm tra bảo mật và các rủi ro liên quan.

**Bước 5 --- Independent Quality Review**

-   Agent hoặc quy trình độc lập đánh giá kết quả.
-   Kiểm tra các trường hợp biên và nguy cơ hồi quy.
-   Xác nhận các tiêu chí Definition of Done.
-   Không đánh dấu hoàn thành nếu thiếu bằng chứng cần thiết.

**Bước 6 --- Human Review / Approval**

Con người xem xét những thay đổi quan trọng, trải nghiệm thực tế, rủi ro
và quyết định phát hành. Mức độ tham gia tùy theo rủi ro; không cần
duyệt thủ công mọi thao tác nhỏ.

**Bước 7 --- Release and Observe**

-   Triển khai theo chính sách.
-   Theo dõi lỗi, hiệu năng và hành vi người dùng.
-   Thu thập phản hồi.
-   Đưa phát hiện trở lại Product Discovery và Product Backlog.

**Bước 8 --- Sprint Review & Retrospective**

-   Review: kiểm tra Increment, kết quả và phản hồi.
-   Retrospective: xác định điều gì hiệu quả, điều gì gây lãng phí và
    thay đổi cụ thể cho chu kỳ tiếp theo.

------------------------------------------------------------------------

## 7. Hệ thống tài liệu vận hành

Tài liệu phải có nguồn sự thật rõ ràng, tránh lặp lại cùng một thông tin
ở nhiều nơi.

  -----------------------------------------------------------------------
  Tài liệu                            Nội dung chính
  ----------------------------------- -----------------------------------
  `AGENTS.md`                         Quy tắc làm việc chung, cách đọc
                                      tài liệu, giới hạn và yêu cầu với
                                      Agent

  `VISION.md`                         Tầm nhìn, vấn đề, người dùng mục
                                      tiêu, giá trị và phạm vi không làm

  `SPEC.md`                           Yêu cầu, luồng nghiệp vụ, business
                                      rules, ngoại lệ và acceptance
                                      criteria

  `ARCHITECTURE.md`                   Kiến trúc, công nghệ, cấu trúc hệ
                                      thống và quy ước kỹ thuật

  `PRODUCT_BACKLOG.md`                Danh sách hạng mục, ưu tiên, phụ
                                      thuộc và trạng thái

  `SPRINT.md`                         Sprint Goal, phạm vi Sprint và tiến
                                      độ

  `QUALITY.md`                        Tiêu chuẩn code, test, bảo mật và
                                      Definition of Done

  `DECISIONS.md`                      Quyết định quan trọng, lý do và
                                      quyết định đã bị thay thế

  `HANDOFF.md`                        Trạng thái hiện tại, việc đã xác
                                      minh, blocker và bước tiếp theo

  `AI_WORKFLOW.md`                    Quy trình điều phối và cách Agent
                                      phối hợp

  `PERMISSION_POLICY.md`              Quyền tự động, quyền cần duyệt và
                                      giới hạn thực thi

  `AI_QUALITY_GATE.md`                Các cổng kiểm tra và bằng chứng bắt
                                      buộc

  `USER_RESEARCH.md`                  Nghiên cứu người dùng và nguồn dữ
                                      liệu

  `JOURNEY_MAP.md`                    Hành trình và điểm đau của người
                                      dùng

  `UX_METRICS.md`                     Chỉ số trải nghiệm và cách đo lường

  `EXPERIMENTS.md`                    Giả thuyết, thử nghiệm và kết quả
  -----------------------------------------------------------------------

Không cần tạo tất cả tài liệu ngay từ đầu. Bắt đầu với bộ tối thiểu phù
hợp với quy mô dự án, sau đó bổ sung khi có nhu cầu thực tế.

### Quản lý ngữ cảnh cho Agent

Có thể tổ chức theo ba lớp:

-   **Lớp 0 --- Mỗi phiên:** `AGENTS.md`, `HANDOFF.md`.
-   **Lớp 1 --- Khi bắt đầu công việc:** `VISION.md`, `ARCHITECTURE.md`,
    `PRODUCT_BACKLOG.md`, `SPRINT.md`.
-   **Lớp 2 --- Theo nhiệm vụ:** các phần liên quan của `SPEC.md`,
    `QUALITY.md`, `DECISIONS.md` và tài liệu chuyên môn.

Không nên nạp toàn bộ tài liệu và lịch sử hội thoại vào mọi phiên. Chỉ
cung cấp ngữ cảnh cần thiết. Code là nguồn sự thật về triển khai; tài
liệu mô tả yêu cầu, quyết định và những điều không thể suy ra dễ dàng từ
code.

------------------------------------------------------------------------

## 8. AI Experience & Orchestration

Đây là một năng lực trọng yếu, không phải phần trang trí giao diện.

### 8.1. Mục tiêu

Giúp con người làm việc với AI hiệu quả, dễ hiểu, đáng tin cậy và không
bị tiêu tốn sự chú ý bởi các thao tác điều phối không cần thiết.

### 8.2. Trách nhiệm

-   Thiết kế trải nghiệm giao việc cho Agent.
-   Quản lý quyền hạn và các lần xin phê duyệt.
-   Hiển thị trạng thái thực thi có ý nghĩa.
-   Quản lý ngữ cảnh xuyên phiên.
-   Điều phối luồng công việc.
-   Hiển thị blocker và quyết định cần con người xử lý.
-   Cung cấp bằng chứng về kết quả.
-   Thu thập phản hồi và cải tiến trải nghiệm.

### 8.3. Control Center

Một giao diện điều hành nên hiển thị:

-   Sprint Goal và tiến độ.
-   Danh sách task và trạng thái.
-   Agent đang xử lý việc gì.
-   Kết quả đã hoàn thành và đã xác minh.
-   Test, build và quality gate.
-   Blocker và phụ thuộc.
-   Yêu cầu phê duyệt đang chờ.
-   Rủi ro và thay đổi quan trọng.
-   Báo cáo Sprint.

Không cần hiển thị từng token hoặc mọi suy nghĩ trung gian. Chỉ hiển thị
thông tin giúp con người hiểu tình trạng và đưa ra quyết định.

### 8.4. Nguyên tắc gián đoạn

AI chỉ nên làm phiền con người khi:

-   Thiếu thông tin quan trọng không thể suy ra an toàn.
-   Có xung đột giữa yêu cầu hoặc quyết định đã duyệt.
-   Sắp thực hiện hành động vượt quyền.
-   Có rủi ro dữ liệu, bảo mật, chi phí hoặc production.
-   Cần quyết định sản phẩm mà AI không có thẩm quyền.

Không hỏi lại những thông tin đã có trong tài liệu hoặc đã được cấp
quyền trong phạm vi phù hợp.

------------------------------------------------------------------------

## 9. Chất lượng và Definition of Done

Một hạng mục không được coi là hoàn thành chỉ vì Agent đã sửa code hoặc
báo cáo xong.

Tùy loại công việc, Definition of Done nên bao gồm:

-   Acceptance criteria được đáp ứng.
-   Code đã được tích hợp đúng phạm vi.
-   Test liên quan đã chạy và đạt.
-   Lint, type check và build đạt khi áp dụng.
-   Diff được kiểm tra, không có thay đổi ngoài phạm vi không giải thích
    được.
-   Không để lộ secrets hoặc dữ liệu nhạy cảm.
-   Tài liệu được cập nhật nếu hành vi hoặc quyết định thay đổi.
-   Các rủi ro còn lại được ghi nhận.
-   Có bằng chứng kiểm chứng.
-   Có phê duyệt của con người khi thay đổi thuộc nhóm cần duyệt.

Không được che giấu test thất bại, tự ý bỏ test để đạt trạng thái xanh
hoặc đánh dấu hoàn thành khi chưa kiểm chứng.

------------------------------------------------------------------------

## 10. Chỉ số đánh giá

Không chỉ đo tốc độ tạo code hoặc số task đóng.

### Product Outcomes

-   Mức độ vấn đề của người dùng được giải quyết.
-   Tỷ lệ sử dụng và hoàn thành tác vụ.
-   Retention và mức độ quay lại.
-   Mức độ hài lòng và niềm tin.
-   Tỷ lệ chuyển đổi hoặc chỉ số kinh doanh phù hợp.

### Delivery & Engineering

-   Lead time từ lúc chọn việc đến khi phát hành.
-   Cycle time.
-   Tỷ lệ hoàn thành Sprint Goal.
-   Tỷ lệ lỗi sau phát hành.
-   Tỷ lệ thay đổi gây sự cố.
-   Thời gian khôi phục khi có sự cố.
-   Tỷ lệ test và quality gate đạt.

### AI Developer Experience

-   Số lần xin quyền không cần thiết.
-   Số lần Agent bị chặn do thiếu ngữ cảnh.
-   Tỷ lệ task hoàn thành có bằng chứng.
-   Tỷ lệ kết quả cần con người sửa lại.
-   Thời gian con người phải giám sát hoặc can thiệp.
-   Mức độ tin tưởng và khả năng hiểu trạng thái của Agent.
-   Tỷ lệ công việc được hoàn thành trong phạm vi quyền đã cấp.

Các chỉ số cần được diễn giải theo bối cảnh. Không tối ưu một chỉ số đơn
lẻ đến mức làm giảm chất lượng, an toàn hoặc giá trị sản phẩm.

------------------------------------------------------------------------

## 11. Những thứ nên giảm hoặc loại bỏ

-   Họp chỉ để đọc trạng thái công việc.
-   Báo cáo tiến độ thủ công khi hệ thống có thể tự tổng hợp.
-   Chia công việc theo chức danh cứng nhắc.
-   Chuyển giao qua nhiều tầng trung gian không tạo thêm giá trị.
-   Tài liệu trùng lặp và không có chủ sở hữu.
-   Xin phép lặp lại cho thao tác an toàn đã được cấp quyền.
-   Chạy Sprint chỉ để đóng nhiều task mà không tạo Increment có giá
    trị.
-   Đánh giá thành công bằng số dòng code, số Agent hoặc lượng token sử
    dụng.
-   Để Agent tự viết code và tự xác nhận chất lượng mà không có kiểm
    chứng độc lập.

Không loại bỏ các năng lực quan trọng như phân tích nghiệp vụ, nghiên
cứu người dùng, kiểm thử, bảo mật và kiến trúc. Có thể gộp vai trò,
nhưng không được bỏ chức năng kiểm soát.

------------------------------------------------------------------------

## 12. Lộ trình triển khai thực tế

Không nên xây một hệ thống điều phối quá phức tạp ngay từ ngày đầu. Có
thể triển khai theo từng mức.

### Giai đoạn 1 --- Nền tảng sản phẩm

-   Viết Product Vision.
-   Xác định người dùng và vấn đề.
-   Tạo Product Backlog.
-   Thiết lập tài liệu yêu cầu và kiến trúc tối thiểu.
-   Xác định tiêu chuẩn chất lượng.

### Giai đoạn 2 --- AI Engineering Workflow

-   Thiết lập môi trường phát triển.
-   Tạo quy tắc Agent trong `AGENTS.md`.
-   Thiết lập Git, test, lint và build.
-   Xác định quyền tự động và quyền cần duyệt.
-   Thiết lập `HANDOFF.md` và báo cáo kết quả.

### Giai đoạn 3 --- Orchestration

-   Tạo luồng phân tích và chia nhỏ task.
-   Điều phối Agent theo năng lực.
-   Quản lý trạng thái và phụ thuộc.
-   Tự động chạy quality gate.
-   Tạo báo cáo Sprint có bằng chứng.

### Giai đoạn 4 --- Experience Intelligence

-   Thu thập phản hồi người dùng thật.
-   Nghiên cứu trải nghiệm làm việc với Agent.
-   Xây journey map và bộ chỉ số.
-   Thử nghiệm các cải tiến.
-   Đánh giá tác động tới chất lượng, thời gian và mức độ tin tưởng.

### Giai đoạn 5 --- Tối ưu và mở rộng

-   Tăng mức tự chủ ở các công việc đã chứng minh an toàn.
-   Tách Agent khi có lợi ích rõ ràng.
-   Tối ưu chi phí và thời gian.
-   Cải thiện giám sát và khả năng phục hồi.
-   Mở rộng quy trình khi độ phức tạp sản phẩm tăng.

------------------------------------------------------------------------

## 13. Kết luận

Mô hình phát triển phần mềm AI-native không phải là xóa bỏ Agile hay
Scrum. Đó là việc giữ lại những nguyên tắc giúp tạo ra sản phẩm tốt,
đồng thời thiết kế lại cách thực thi để tận dụng năng lực AI.

Ba nền tảng cần kết hợp:

1.  **Product Operating System** --- quản lý tầm nhìn, Discovery, yêu
    cầu, ưu tiên và vòng phản hồi sản phẩm.
2.  **AI Agent Operating System** --- quản lý Agent, điều phối, ngữ
    cảnh, quyền hạn, thực thi và kiểm chứng.
3.  **AI Developer Experience System** --- thiết kế trải nghiệm cộng tác
    giữa con người và AI, giảm ma sát và cải thiện niềm tin, hiệu quả.

Khi ba nền tảng này phối hợp tốt, một người có thể điều hành một hệ
thống phát triển sản phẩm với nhiều năng lực AI mà không phải tự mình
làm người chuyển tiếp giữa hàng loạt công cụ và Agent.

**Nguyên tắc cốt lõi:** Con người tập trung vào vấn đề, giá trị, ưu tiên
và quyết định. AI đảm nhiệm phần thực thi có thể tự động hóa. Hệ thống
chịu trách nhiệm điều phối, kiểm chứng và làm rõ khi nào cần con người
can thiệp.
