# Quy trình tư vấn tuyển sinh giáo dục minh bạch và hợp đồng đào tạo

> **Nhóm chuyên môn:** Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục | **Kho độc lập:** `vbc-official/hpe-student-enrollment-counseling` | **Giấy phép:** MIT

Chuẩn hóa quy trình tư vấn tuyển sinh, kiểm tra đầu vào (Placement Test), công khai học phí - lộ trình và ký kết Hợp đồng đào tạo minh bạch nhằm tăng tỷ lệ chuyển đổi bền vững và loại bỏ rủi ro khiếu nại hoàn phí.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình tư vấn tuyển sinh giáo dục minh bạch và hợp đồng đào tạo** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Trung tâm ngoại ngữ, trường tư thục, đơn vị đào tạo nghề hoặc EdTech cần chuẩn hóa kịch bản tư vấn tuyển sinh của đội ngũ Admission/Sale.
- Xảy ra tình trạng tư vấn viên hứa hẹn quá mức ('cam kết đầu ra 100% không cần học', 'bao đậu') gây khiếu nại và đòi hoàn học phí.
- Cần soạn thảo Hợp đồng đào tạo / Phiếu đăng ký học và Chính sách bảo lưu - chuyển nhượng - hoàn học phí đúng luật Bảo vệ quyền lợi người tiêu dùng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hpe-student-enrollment-counseling` để thực hiện: Quy trình tư vấn tuyển sinh giáo dục minh bạch và hợp đồng đào tạo."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình tư vấn tuyển sinh giáo dục minh bạch và hợp đồng đào tạo."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình tư vấn tuyển sinh giáo dục minh bạch và hợp đồng đào tạo."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Bảo vệ quyền lợi người tiêu dùng 19/2023/QH15 (quy định về hợp đồng theo mẫu, điều kiện giao dịch chung và cung cấp thông tin minh bạch).
- Nghị định 125/2024/NĐ-CP và Thông tư 21/2018/TT-BGDĐT về công khai thông tin chất lượng đào tạo, học phí và quyền lợi học viên.
- Bộ luật Dân sự 2015 về giao kết hợp đồng dịch vụ đào tạo và trách nhiệm dân sự khi vi phạm cam kết.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin các khóa học & Lộ trình** | Trình độ đầu vào, chuẩn đầu ra, tổng số giờ học, sĩ số lớp tối đa, giáo trình và điều kiện học lại. |
| **Bảng học phí & Chính sách ưu đãi** | Học phí niêm yết, các khoản phụ phí (giáo trình, lệ phí thi), chính sách trả góp và ưu đãi hợp lệ. |
| **Quy trình đánh giá đầu vào** | Bài kiểm tra trình độ (Placement Test) và phiếu phỏng vấn nhu cầu học viên. |
| **Mẫu Hợp đồng đào tạo hiện hành** | Các điều khoản về bảo lưu, chuyển lớp, hủy khóa học và hoàn trả học phí. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin các khóa học & Lộ trình": "<Trình độ đầu vào, chuẩn đầu ra, tổng số giờ học,>",
  "Bảng học phí & Chính sách ưu đãi": "<Học phí niêm yết, các khoản phụ phí (giáo trình,>",
  "Quy trình đánh giá đầu vào": "<Bài kiểm tra trình độ (Placement Test) và phiếu >",
  "Mẫu Hợp đồng đào tạo hiện hành": "<Các điều khoản về bảo lưu, chuyển lớp, hủy khóa >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Tiếp nhận nhu cầu và thực hiện Đánh giá đầu vào (Placement Test)
  - Khai thác rõ mục tiêu học tập, quỹ thời gian tự học hàng tuần, ngân sách và lịch sử học tập trước đây của học viên/phụ huynh.
  - Bắt buộc thực hiện bài kiểm tra năng lực đầu vào (Placement Test) trước khi xếp lớp; tuyệt đối không bán khóa học sai trình độ chỉ để chạy doanh số.

### Bước 2: Tư vấn lộ trình trung thực dựa trên dữ liệu và cam kết hai chiều
  - Trình bày lộ trình học phù hợp với kết quả test đầu vào, nêu rõ khối lượng bài tập tự học và tỷ lệ chuyên cần tối thiểu học viên phải đáp ứng.
  - Loại bỏ mọi lời hứa 'cam kết đầu ra vô điều kiện'; nếu có chính sách học lại miễn phí khi chưa đạt đầu ra, phải nêu rõ 3 điều kiện đi kèm (chuyên cần >= 85%, nộp đủ bài tập, tham gia thi thử).

### Bước 3: Công khai minh bạch tổng chi phí và Chính sách hoàn/bảo lưu
  - Thông báo rõ ràng tổng học phí, các khoản thu ngoài học phí (sách, đồng phục, phí thi chứng chỉ quốc tế) và lịch đóng phí trước khi nhận cọc.
  - Giải thích trực tiếp 3 điều khoản quan trọng nhất: điều kiện bảo lưu tối đa bao lâu, phí chuyển nhượng (nếu có) và công thức hoàn phí nếu học viên nghỉ giữa chừng.

### Bước 4: Ký kết Hợp đồng đào tạo / Phiếu đăng ký và lưu bằng chứng xác nhận
  - Giao Hợp đồng đào tạo hoặc Điều khoản dịch vụ cho phụ huynh/học viên đọc kỹ và ký xác nhận (bản giấy hoặc e-Contract có OTP/Email xác nhận).
  - Xuất hóa đơn/biên lai thu tiền hợp lệ ghi rõ tên khóa học, số buổi và mã hợp đồng.

### Bước 5: Bàn giao thông tin cho Bộ phận Giáo vụ (Academic Handover) và QA
  - Chuyển hồ sơ học viên (kết quả test đầu vào, mục tiêu, lưu ý đặc biệt) sang Giáo vụ trước ngày khai giảng để giảng viên nắm bắt.
  - Bộ phận CSKH/QA gọi điện chào mừng (Welcome Call) sau buổi học đầu tiên để xác nhận lại kỳ vọng của học viên khớp với lời tư vấn.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc Cam kết 2 chiều: Trung tâm cam kết chất lượng giảng dạy & hỗ trợ học lại <-> Học viên cam kết chuyên cần (thường >= 80-85%) & hoàn thành bài tập (>= 80%).
- Công thức minh bạch hoàn phí khi học viên đơn phương chấm dứt (tham khảo chuẩn bảo vệ người tiêu dùng): Số tiền hoàn = Học phí đã đóng - (Đơn giá/buổi x Số buổi đã học) - Phí quản lý/tài liệu đã cấp (nếu có quy định rõ trong hợp đồng).
- Cấm tuyệt đối: Nhân viên tư vấn tự ý hứa miệng ngoài hợp đồng bằng tin nhắn cá nhân; mọi cam kết đặc biệt phải ghi thành Phụ lục hợp đồng có dấu công ty.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Tư vấn viên ép khách hàng đóng tiền cọc giữ chỗ vội vàng mà không cho đọc điều khoản không hoàn cọc hoặc điều kiện học lại.
- [!] Xếp học viên mất gốc vào lớp trình độ cao hơn để đủ sĩ số khai giảng, dẫn đến học viên bỏ học sau 2 tuần và khiếu nại đòi hoàn tiền.
- [!] Thu học phí gói dài hạn (2-3 năm) nhưng không tách bạch lộ trình từng cấp độ và không có cơ chế giải quyết minh bạch khi đóng cửa cơ sở hoặc đổi lịch.

### Checklist đầu ra bắt buộc
- [ ] Quy trình tư vấn tuyển sinh 5 bước gắn liền với bài Placement Test bắt buộc.
- [ ] Bộ kịch bản tư vấn minh bạch và Danh sách các câu nói bị cấm (Do's & Don'ts) cho đội ngũ Admission.
- [ ] Mẫu Hợp đồng đào tạo / Điều khoản dịch vụ chuẩn Luật Bảo vệ quyền lợi người tiêu dùng 2023.
- [ ] Biểu mẫu Bàn giao học viên (Sale-to-Academic Handover) và Kịch bản Welcome Call kiểm tra chéo.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hpe-student-enrollment-counseling.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hpe-student-enrollment-counseling` (Windows) hoặc `~/.gemini/config/plugins/hpe-student-enrollment-counseling` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hpe-student-enrollment-counseling/` vào `.agents/skills/hpe-student-enrollment-counseling` hoặc `.claude/skills/hpe-student-enrollment-counseling`.

### Cấu trúc tệp trong Repository
```text
hpe-student-enrollment-counseling/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hpe-student-enrollment-counseling/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
