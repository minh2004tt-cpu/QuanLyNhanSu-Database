# 🏢 HỆ THỐNG QUẢN LÝ NHÂN SỰ

> **Bài tập lớn môn Cơ Sở Dữ Liệu**  
> Trường: Đai Học Giao Thông Vận Tải
> Lớp: KỸ SƯ VIỄN THÔNG  
> Học kỳ: I – Năm học 2025–2026

---

## 👥 Thành Viên Nhóm

| STT | Họ và Tên | MSSV | Vai trò |
|-----|-----------|------|---------|
| 1   | *(Họ tên thành viên 1)* | *(MSSV)* | Nhóm trưởng |
| 2   |Đào Đức Minh| *(MSSV)* | Thành viên |
| 3   | *(Họ tên thành viên 3)* | *(MSSV)* | Thành viên |
| 4   | *(Họ tên thành viên 4)* | *(MSSV)* | Thành viên |
| 5   | *(Họ tên thành viên 4)* | *(MSSV)* | Thành viên |
---

## 🛠️ Công Nghệ Sử Dụng

| Công nghệ | Phiên bản | Mục đích |
|-----------|-----------|----------|
| **Microsoft SQL Server** | 2019 / 2022 | Hệ quản trị cơ sở dữ liệu chính |
| **SQL Server Management Studio (SSMS)** | 19.x | Công cụ quản lý và truy vấn |
| **T-SQL (Transact-SQL)** | — | Ngôn ngữ truy vấn & lập trình CSDL |

---

## 📋 Giới Thiệu Tổng Quan

Hệ thống **Quản lý Nhân Sự** là một cơ sở dữ liệu được thiết kế nhằm tin học hóa các nghiệp vụ quản lý nhân sự trong doanh nghiệp. Hệ thống cho phép lưu trữ và xử lý các thông tin liên quan đến:

- Cơ cấu tổ chức (phòng ban, chức vụ)
- Thông tin cá nhân và công việc của nhân viên
- Hợp đồng lao động
- Chấm công hàng tháng
- Tính toán và quản lý bảng lương

Hệ thống giúp bộ phận nhân sự **giảm thiểu công việc thủ công**, **tăng độ chính xác** trong quản lý dữ liệu và **dễ dàng truy xuất thông tin** khi cần thiết.

---

## 🗄️ Cấu Trúc Cơ Sở Dữ Liệu

### Sơ đồ quan hệ giữa các bảng

```
┌────────────┐        ┌──────────────┐        ┌────────────┐
│  PhongBan  │        │   NhanVien   │        │   ChucVu   │
│────────────│◄───────│──────────────│────────►│────────────│
│ MaPB (PK)  │  1   n │ MaNV  (PK)   │ n    1 │ MaCV (PK)  │
│ TenPB      │        │ HoTen        │        │ TenCV      │
│ DiaDiem    │        │ NgaySinh     │        │ LuongCoBan │
│ SDT        │        │ GioiTinh     │        └────────────┘
└────────────┘        │ CCCD         │
                      │ MaPB (FK)    │
                      │ MaCV (FK)    │
                      └──────┬───────┘
                             │ 1
              ┌──────────────┼──────────────┐
              │ n            │ n            │ n
    ┌─────────▼──────┐ ┌─────▼──────┐ ┌────▼───────────┐
    │    HopDong     │ │  ChamCong  │ │   BangLuong    │
    │────────────────│ │────────────│ │────────────────│
    │ MaHD (PK)      │ │ MaCC (PK)  │ │ MaBL (PK)      │
    │ MaNV (FK)      │ │ MaNV (FK)  │ │ MaNV (FK)      │
    │ LoaiHopDong    │ │ Thang      │ │ Thang / Nam    │
    │ NgayBatDau     │ │ Nam        │ │ LuongCoBan     │
    │ NgayKetThuc    │ │ NgayLamViec│ │ PhuCap/Thuong  │
    │ LuongThoa      │ │ GioLamThem │ │ TongLuong      │
    └────────────────┘ └────────────┘ └────────────────┘
```

### Mô tả các bảng

| Bảng | Số cột | Mô tả chức năng |
|------|--------|-----------------|
| **PhongBan** | 4 | Lưu thông tin các phòng ban trong công ty |
| **ChucVu** | 4 | Lưu danh sách chức vụ và mức lương cơ bản |
| **NhanVien** | 12 | Lưu toàn bộ thông tin cá nhân và nghề nghiệp của nhân viên |
| **HopDong** | 8 | Quản lý hợp đồng lao động của từng nhân viên |
| **ChamCong** | 9 | Ghi nhận ngày công, giờ làm thêm theo từng tháng |
| **BangLuong** | 10 | Tính toán và lưu bảng lương hàng tháng |

---

## ⚙️ Phân Rã Chức Năng

### 1. 🏗️ Quản lý Cơ Cấu Tổ Chức
- Thêm / sửa / xóa thông tin **phòng ban**
- Thêm / sửa / xóa **chức vụ** và mức lương cơ bản tương ứng
- Xem danh sách phòng ban và số lượng nhân viên từng phòng

### 2. 👤 Quản lý Nhân Viên
- Thêm mới nhân viên vào hệ thống
- Cập nhật thông tin cá nhân (địa chỉ, số điện thoại, email...)
- Chuyển nhân viên sang phòng ban / chức vụ khác
- Cập nhật trạng thái: *Đang làm việc / Nghỉ phép / Nghỉ việc*
- Tìm kiếm nhân viên theo tên, phòng ban, chức vụ

### 3. 📄 Quản lý Hợp Đồng Lao Động
- Tạo hợp đồng mới (thử việc / chính thức / thời vụ)
- Theo dõi thời hạn hợp đồng
- Cảnh báo hợp đồng sắp hết hạn
- Lịch sử hợp đồng của từng nhân viên

### 4. 📅 Quản lý Chấm Công
- Nhập dữ liệu chấm công hàng tháng
- Thống kê ngày làm việc, ngày nghỉ phép, nghỉ không phép
- Ghi nhận giờ làm thêm
- Báo cáo chuyên cần theo phòng ban

### 5. 💰 Quản lý Bảng Lương
- Tự động tính tổng lương = Lương cơ bản + Phụ cấp + Thưởng + Lương thêm giờ − Khấu trừ
- Xuất bảng lương theo tháng
- Thống kê quỹ lương theo phòng ban
- So sánh lương trung bình giữa các phòng ban

### 6. 📊 Báo Cáo & Thống Kê
- Thống kê nhân viên theo giới tính, phòng ban
- Báo cáo tổng quỹ lương hàng tháng
- Danh sách nhân viên đi làm đầy đủ
- Nhân viên có giờ làm thêm nhiều nhất

---

## 🚀 Hướng Dẫn Cài Đặt & Chạy

### Yêu cầu hệ thống
- Microsoft SQL Server 2019 trở lên
- SQL Server Management Studio (SSMS) 18.x trở lên

### Các bước thực hiện

**Bước 1:** Mở SSMS và kết nối vào SQL Server

```
Server name: .\SQLEXPRESS  (hoặc localhost\SQLEXPRESS)
Authentication: Windows Authentication
```

**Bước 2:** Mở file script

```
File → Open → File → Chọn file QuanLyNhanSu.sql
```

**Bước 3:** Chạy toàn bộ script

```
Nhấn F5 hoặc nút Execute
```

**Bước 4:** Kiểm tra kết quả

```sql
USE QuanLyNhanSu;
SELECT * FROM NhanVien;
SELECT * FROM BangLuong;
```

---

## 📁 Cấu Trúc Thư Mục

```
CSDL_BTL/
│
├── QuanLyNhanSu.sql       # Script tạo CSDL, bảng và dữ liệu mẫu
├── README.md              # Tài liệu mô tả dự án
└── (Báo cáo BTL.docx)     # Báo cáo bài tập lớn (nếu có)
```

---

## 📌 Các Ràng Buộc Toàn Vẹn Dữ Liệu

| Ràng buộc | Bảng | Mô tả |
|-----------|------|-------|
| `PRIMARY KEY` | Tất cả | Định danh duy nhất cho mỗi bản ghi |
| `FOREIGN KEY` | NhanVien, HopDong, ChamCong, BangLuong | Đảm bảo tính nhất quán tham chiếu |
| `UNIQUE` | NhanVien (CCCD, Email) | Không trùng lặp CCCD và Email |
| `CHECK` | NhanVien, ChamCong, BangLuong | Giới hạn giá trị hợp lệ |
| `DEFAULT` | ChamCong, BangLuong | Giá trị mặc định khi không nhập |
| `COMPUTED COLUMN` | BangLuong (TongLuong) | Tự động tính tổng lương |

---

*© 2025 – Nhóm *(Tên nhóm)* – Bài tập lớn môn Cơ Sở Dữ Liệu*
