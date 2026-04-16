-- ============================================
-- HỆ THỐNG QUẢN LÝ NHÂN SỰ
-- Môn: Cơ Sở Dữ Liệu
-- ============================================

-- Tạo và sử dụng database
CREATE DATABASE QuanLyNhanSu;
GO
USE QuanLyNhanSu;
GO

-- ============================================
-- BẢNG 1: PHÒNG BAN
-- ============================================
CREATE TABLE PhongBan (
    MaPB        CHAR(10)        PRIMARY KEY,
    TenPB       NVARCHAR(100)   NOT NULL,
    DiaDiem     NVARCHAR(200),
    SoDienThoai VARCHAR(15)
);

-- ============================================
-- BẢNG 2: CHỨC VỤ
-- ============================================
CREATE TABLE ChucVu (
    MaCV        CHAR(10)        PRIMARY KEY,
    TenCV       NVARCHAR(100)   NOT NULL,
    MoTa        NVARCHAR(300),
    LuongCoBan  DECIMAL(15,2)   NOT NULL CHECK (LuongCoBan >= 0)
);

-- ============================================
-- BẢNG 3: NHÂN VIÊN
-- ============================================
CREATE TABLE NhanVien (
    MaNV        CHAR(10)        PRIMARY KEY,
    HoTen       NVARCHAR(100)   NOT NULL,
    NgaySinh    DATE            NOT NULL,
    GioiTinh    NVARCHAR(5)     CHECK (GioiTinh IN (N'Nam', N'Nữ')),
    CCCD        VARCHAR(12)     UNIQUE NOT NULL,
    SoDienThoai VARCHAR(15),
    Email       VARCHAR(100)    UNIQUE,
    DiaChi      NVARCHAR(300),
    NgayVaoLam  DATE            NOT NULL,
    MaPB        CHAR(10)        FOREIGN KEY REFERENCES PhongBan(MaPB),
    MaCV        CHAR(10)        FOREIGN KEY REFERENCES ChucVu(MaCV),
    TrangThai   NVARCHAR(20)    DEFAULT N'Đang làm việc'
                                CHECK (TrangThai IN (N'Đang làm việc', N'Nghỉ việc', N'Nghỉ phép'))
);

-- ============================================
-- BẢNG 4: HỢP ĐỒNG LAO ĐỘNG
-- ============================================
CREATE TABLE HopDong (
    MaHD        CHAR(10)        PRIMARY KEY,
    MaNV        CHAR(10)        NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV),
    LoaiHopDong NVARCHAR(50)    NOT NULL 
                                CHECK (LoaiHopDong IN (N'Thử việc', N'Chính thức', N'Thời vụ')),
    NgayBatDau  DATE            NOT NULL,
    NgayKetThuc DATE,
    LuongThoa   DECIMAL(15,2)   NOT NULL CHECK (LuongThoa >= 0),
    GhiChu      NVARCHAR(500),
    CONSTRAINT CHK_NgayHD CHECK (NgayKetThuc IS NULL OR NgayKetThuc > NgayBatDau)
);

-- ============================================
-- BẢNG 5: CHẤM CÔNG
-- ============================================
CREATE TABLE ChamCong (
    MaCC        INT             IDENTITY(1,1) PRIMARY KEY,
    MaNV        CHAR(10)        NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV),
    Thang       INT             NOT NULL CHECK (Thang BETWEEN 1 AND 12),
    Nam         INT             NOT NULL CHECK (Nam >= 2000),
    NgayLamViec INT             DEFAULT 0 CHECK (NgayLamViec >= 0),
    NgayNghiPhep INT            DEFAULT 0 CHECK (NgayNghiPhep >= 0),
    NgayNghiKP  INT             DEFAULT 0 CHECK (NgayNghiKP >= 0),
    GioLamThem  DECIMAL(5,1)    DEFAULT 0 CHECK (GioLamThem >= 0),
    CONSTRAINT UQ_ChamCong UNIQUE (MaNV, Thang, Nam)
);

-- ============================================
-- BẢNG 6: BẢNG LƯƠNG
-- ============================================
CREATE TABLE BangLuong (
    MaBL        INT             IDENTITY(1,1) PRIMARY KEY,
    MaNV        CHAR(10)        NOT NULL FOREIGN KEY REFERENCES NhanVien(MaNV),
    Thang       INT             NOT NULL CHECK (Thang BETWEEN 1 AND 12),
    Nam         INT             NOT NULL CHECK (Nam >= 2000),
    LuongCoBan  DECIMAL(15,2)   NOT NULL,
    PhuCap      DECIMAL(15,2)   DEFAULT 0,
    Thuong      DECIMAL(15,2)   DEFAULT 0,
    KhauTru     DECIMAL(15,2)   DEFAULT 0,
    LuongThuong DECIMAL(15,2)   DEFAULT 0, -- lương làm thêm
    TongLuong   AS (LuongCoBan + PhuCap + Thuong + LuongThuong - KhauTru) PERSISTED,
    NgayTra     DATE,
    CONSTRAINT UQ_BangLuong UNIQUE (MaNV, Thang, Nam)
);
GO

-- ============================================
-- NHẬP DỮ LIỆU MẪU
-- ============================================

-- Phòng ban
INSERT INTO PhongBan VALUES
    ('PB001', N'Phòng Giám Đốc',       N'Tầng 5, Tòa nhà A', '024-3456-7890'),
    ('PB002', N'Phòng Nhân Sự',        N'Tầng 2, Tòa nhà A', '024-3456-7891'),
    ('PB003', N'Phòng Kế Toán',        N'Tầng 2, Tòa nhà B', '024-3456-7892'),
    ('PB004', N'Phòng Kỹ Thuật',       N'Tầng 3, Tòa nhà B', '024-3456-7893'),
    ('PB005', N'Phòng Kinh Doanh',     N'Tầng 4, Tòa nhà A', '024-3456-7894');

-- Chức vụ
INSERT INTO ChucVu VALUES
    ('CV001', N'Giám Đốc',             N'Quản lý toàn bộ công ty',          25000000),
    ('CV002', N'Trưởng Phòng',         N'Quản lý phòng ban',                15000000),
    ('CV003', N'Nhân Viên',            N'Nhân viên thực hiện công việc',     8000000),
    ('CV004', N'Kế Toán Trưởng',       N'Phụ trách tài chính kế toán',      18000000),
    ('CV005', N'Kỹ Sư',               N'Phụ trách kỹ thuật',               12000000);

-- Nhân viên
INSERT INTO NhanVien VALUES
    ('NV001', N'Nguyễn Văn An',   '1980-05-15', N'Nam',  '001080012345', '0901234567', 'an.nguyen@cty.com',   N'Hà Nội', '2010-01-01', 'PB001', 'CV001', N'Đang làm việc'),
    ('NV002', N'Trần Thị Bình',   '1985-08-20', N'Nữ',   '001085023456', '0912345678', 'binh.tran@cty.com',   N'Hà Nội', '2015-03-15', 'PB002', 'CV002', N'Đang làm việc'),
    ('NV003', N'Lê Văn Cường',    '1990-12-10', N'Nam',  '001090034567', '0923456789', 'cuong.le@cty.com',    N'Hà Nội', '2018-06-01', 'PB003', 'CV003', N'Đang làm việc'),
    ('NV004', N'Phạm Thị Dung',   '1988-03-25', N'Nữ',   '001088045678', '0934567890', 'dung.pham@cty.com',   N'Hà Nội', '2016-09-01', 'PB003', 'CV004', N'Đang làm việc'),
    ('NV005', N'Hoàng Văn Em',    '1992-07-30', N'Nam',  '001092056789', '0945678901', 'em.hoang@cty.com',    N'Hà Nội', '2020-02-15', 'PB004', 'CV005', N'Đang làm việc'),
    ('NV006', N'Ngô Thị Phương',  '1995-11-05', N'Nữ',   '001095067890', '0956789012', 'phuong.ngo@cty.com',  N'Hà Nội', '2022-04-01', 'PB005', 'CV003', N'Đang làm việc'),
    ('NV007', N'Vũ Đức Giang',    '1987-04-18', N'Nam',  '001087078901', '0967890123', 'giang.vu@cty.com',    N'Hà Nội', '2014-07-01', 'PB004', 'CV002', N'Đang làm việc'),
    ('NV008', N'Đặng Thị Hoa',    '1993-09-22', N'Nữ',   '001093089012', '0978901234', 'hoa.dang@cty.com',    N'Hà Nội', '2021-01-10', 'PB005', 'CV003', N'Nghỉ phép');

-- Hợp đồng
INSERT INTO HopDong VALUES
    ('HD001', 'NV001', N'Chính thức', '2010-01-01', NULL,         25000000, N'Hợp đồng không xác định thời hạn'),
    ('HD002', 'NV002', N'Chính thức', '2015-03-15', NULL,         15000000, N'Hợp đồng không xác định thời hạn'),
    ('HD003', 'NV003', N'Chính thức', '2018-06-01', NULL,          8000000, N'Hợp đồng 3 năm tự động gia hạn'),
    ('HD004', 'NV004', N'Chính thức', '2016-09-01', NULL,         18000000, N'Hợp đồng không xác định thời hạn'),
    ('HD005', 'NV005', N'Chính thức', '2020-02-15', NULL,         12000000, N'Hợp đồng 3 năm'),
    ('HD006', 'NV006', N'Thử việc',   '2022-04-01', '2022-07-01',  6400000, N'Hợp đồng thử việc 3 tháng'),
    ('HD007', 'NV006', N'Chính thức', '2022-07-01', NULL,          8000000, N'Hợp đồng chính thức sau thử việc'),
    ('HD008', 'NV007', N'Chính thức', '2014-07-01', NULL,         15000000, N'Hợp đồng không xác định thời hạn'),
    ('HD009', 'NV008', N'Chính thức', '2021-01-10', NULL,          8000000, N'Hợp đồng 3 năm');

-- Chấm công tháng 3/2025
INSERT INTO ChamCong (MaNV, Thang, Nam, NgayLamViec, NgayNghiPhep, NgayNghiKP, GioLamThem) VALUES
    ('NV001', 3, 2025, 22, 0, 0, 5),
    ('NV002', 3, 2025, 21, 1, 0, 0),
    ('NV003', 3, 2025, 20, 0, 2, 8),
    ('NV004', 3, 2025, 22, 0, 0, 0),
    ('NV005', 3, 2025, 19, 2, 1, 12),
    ('NV006', 3, 2025, 22, 0, 0, 4),
    ('NV007', 3, 2025, 21, 1, 0, 6),
    ('NV008', 3, 2025, 10, 12, 0, 0);

-- Bảng lương tháng 3/2025
INSERT INTO BangLuong (MaNV, Thang, Nam, LuongCoBan, PhuCap, Thuong, KhauTru, LuongThuong, NgayTra) VALUES
    ('NV001', 3, 2025, 25000000, 3000000, 2000000, 500000,  250000, '2025-03-31'),
    ('NV002', 3, 2025, 15000000, 2000000, 1000000, 300000,       0, '2025-03-31'),
    ('NV003', 3, 2025,  8000000, 1000000,       0, 200000,  400000, '2025-03-31'),
    ('NV004', 3, 2025, 18000000, 2000000, 1500000, 400000,       0, '2025-03-31'),
    ('NV005', 3, 2025, 12000000, 1500000,  500000, 250000,  600000, '2025-03-31'),
    ('NV006', 3, 2025,  8000000, 1000000,       0, 200000,  200000, '2025-03-31'),
    ('NV007', 3, 2025, 15000000, 2000000, 1000000, 300000,  300000, '2025-03-31'),
    ('NV008', 3, 2025,  8000000, 1000000,       0, 200000,       0, '2025-03-31');
GO

-- ============================================
-- CÁC CÂU TRUY VẤN MẪU (QUERIES)
-- ============================================

-- 1. Danh sách nhân viên đầy đủ thông tin
SELECT 
    nv.MaNV,
    nv.HoTen,
    nv.GioiTinh,
    nv.NgaySinh,
    pb.TenPB AS PhongBan,
    cv.TenCV AS ChucVu,
    nv.TrangThai
FROM NhanVien nv
JOIN PhongBan pb ON nv.MaPB = pb.MaPB
JOIN ChucVu cv ON nv.MaCV = cv.MaCV
ORDER BY nv.MaPB, nv.HoTen;

-- 2. Bảng lương tháng 3/2025
SELECT 
    nv.MaNV,
    nv.HoTen,
    pb.TenPB AS PhongBan,
    bl.LuongCoBan,
    bl.PhuCap,
    bl.Thuong,
    bl.LuongThuong,
    bl.KhauTru,
    bl.TongLuong,
    bl.NgayTra
FROM BangLuong bl
JOIN NhanVien nv ON bl.MaNV = nv.MaNV
JOIN PhongBan pb ON nv.MaPB = pb.MaPB
WHERE bl.Thang = 3 AND bl.Nam = 2025
ORDER BY bl.TongLuong DESC;

-- 3. Tổng quỹ lương theo phòng ban tháng 3/2025
SELECT 
    pb.TenPB,
    COUNT(nv.MaNV)      AS SoNhanVien,
    SUM(bl.TongLuong)   AS TongQuyLuong,
    AVG(bl.TongLuong)   AS LuongTrungBinh
FROM BangLuong bl
JOIN NhanVien nv ON bl.MaNV = nv.MaNV
JOIN PhongBan pb ON nv.MaPB = pb.MaPB
WHERE bl.Thang = 3 AND bl.Nam = 2025
GROUP BY pb.MaPB, pb.TenPB
ORDER BY TongQuyLuong DESC;

-- 4. Nhân viên đi làm đầy đủ (không nghỉ không phép)
SELECT 
    nv.HoTen,
    pb.TenPB,
    cc.NgayLamViec,
    cc.NgayNghiPhep,
    cc.NgayNghiKP,
    cc.GioLamThem
FROM ChamCong cc
JOIN NhanVien nv ON cc.MaNV = nv.MaNV
JOIN PhongBan pb ON nv.MaPB = pb.MaPB
WHERE cc.NgayNghiKP = 0 AND cc.Thang = 3 AND cc.Nam = 2025;

-- 5. Nhân viên có hợp đồng còn hiệu lực
SELECT 
    nv.HoTen,
    hd.LoaiHopDong,
    hd.NgayBatDau,
    hd.NgayKetThuc,
    hd.LuongThoa
FROM HopDong hd
JOIN NhanVien nv ON hd.MaNV = nv.MaNV
WHERE hd.NgayKetThuc IS NULL OR hd.NgayKetThuc >= GETDATE()
ORDER BY hd.NgayBatDau;

-- 6. Thống kê số nhân viên theo giới tính từng phòng ban
SELECT 
    pb.TenPB,
    SUM(CASE WHEN nv.GioiTinh = N'Nam' THEN 1 ELSE 0 END) AS SoNam,
    SUM(CASE WHEN nv.GioiTinh = N'Nữ'  THEN 1 ELSE 0 END) AS SoNu,
    COUNT(nv.MaNV) AS TongSo
FROM NhanVien nv
JOIN PhongBan pb ON nv.MaPB = pb.MaPB
GROUP BY pb.MaPB, pb.TenPB;
GO
