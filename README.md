# Developer CVs — Trương Anh Phương

Repository lưu trữ template CV chuẩn và các phiên bản CV tùy biến theo từng vị trí / công ty ứng tuyển.

## Cấu trúc thư mục

- `template/cv-styles.css` — Stylesheet dùng chung cho toàn bộ CV (A4, header, avatar, bảng Technical Skills, footer đánh số trang).
- `assets/avatar.png` — Ảnh đại diện gốc.
- `variants/senior/` — Bản CV Senior chuẩn (`cv.html` & `cv.pdf`).
- `variants/junior/` — Bản CV Junior chuẩn (`cv.html` & `cv.pdf`).
- `applications/` — Các bản CV được tinh chỉnh riêng cho từng công ty / JD.
- `originals/` — 2 file PDF mẫu ban đầu để đối chiếu.
- `build-pdf.ps1` — Script xuất file HTML sang PDF bằng Chrome/Edge headless.

## Cách tạo PDF

Xuất toàn bộ CV trong `variants/` và `applications/`:

```powershell
.\build-pdf.ps1 -All
```

Xuất một file cụ thể:

```powershell
.\build-pdf.ps1 -InputHtml variants\senior\cv.html -OutputPdf variants\senior\CV_Truong_Anh_Phuong_S.pdf
```
