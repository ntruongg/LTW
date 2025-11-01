CREATE TABLE KhachHang (
    MaKH INT PRIMARY KEY,
    HoTen NVARCHAR(100),
    NgaySinh DATE,
    GioiTinh NVARCHAR(10),
    DienThoai VARCHAR(15),
    TaiKhoan NVARCHAR(50),
    MatKhau NVARCHAR(50),
    Email NVARCHAR(100),
    DiaChi NVARCHAR(200)
);

CREATE TABLE NhaXuatBan (
    MaNXB INT PRIMARY KEY,
    TenNXB NVARCHAR(200),
    DiaChi NVARCHAR(200),
    DienThoai VARCHAR(15)
);

CREATE TABLE DonHang (
    MaDonHang INT PRIMARY KEY,
    NgayDat DATE,
    NgayGiao DATE,
    DaThanhToan BIT,
    TinhTrangGiaoHang NVARCHAR(50) CHECK (TinhTrangGiaoHang IN (N'Đã giao',N'Chưa giao')),
    MaKH INT REFERENCES KhachHang(MaKH)
);


CREATE TABLE ChuDe (
    MaChuDe INT PRIMARY KEY,
    TenChuDe NVARCHAR(100)
);

CREATE TABLE Sach (
    MaSach INT PRIMARY KEY,
    TenSach NVARCHAR(200),
    GiaBan DECIMAL(18,2),
    MoTa NVARCHAR(MAX),
    NgayCapNhat DATE,
    AnhBia NVARCHAR(200),
    SoLuongTon INT,
    MaChuDe INT REFERENCES ChuDe(MaChuDe),
    MaNXB INT REFERENCES NhaXuatBan(MaNXB)
);

CREATE TABLE ChiTietDonHang (
    MaDonHang INT REFERENCES DonHang(MaDonHang),
    MaSach INT REFERENCES Sach(MaSach),
    SoLuong INT,
    DonGia DECIMAL(18,2),
    PRIMARY KEY (MaDonHang, MaSach)
);




CREATE TABLE TacGia (
    MaTacGia INT PRIMARY KEY,
    TenTacGia NVARCHAR(100),
    DiaChi NVARCHAR(200),
    TieuSu NVARCHAR(MAX),
    DienThoai VARCHAR(15)
);

CREATE TABLE ThamGia (
    MaSach INT REFERENCES Sach(MaSach),
    MaTacGia INT REFERENCES TacGia(MaTacGia),
    VaiTro NVARCHAR(50),
    ViTri NVARCHAR(50),
    PRIMARY KEY (MaSach, MaTacGia)
);

INSERT INTO KhachHang (MaKH, HoTen, NgaySinh, GioiTinh, DienThoai, TaiKhoan, MatKhau, Email, DiaChi) VALUES
(1, N'Nguyen Van A', '1990-01-01', N'Nam', '0912345678', N'nguyenvana', N'123456', 'a@gmail.com', N'Hanoi'),
(2, N'Tran Thi B', '1992-05-12', N'Nu', '0987654321', N'tranthib', N'123456', 'b@gmail.com', N'Ho Chi Minh'),
(3, N'Le Van C', '1988-11-23', N'Nam', '0911223344', N'levanc', N'123456', 'c@gmail.com', N'Da Nang'),
(4, N'Pham Thi D', '1995-07-30', N'Nu', '0933445566', N'phamthid', N'123456', 'd@gmail.com', N'Hai Phong'),
(5, N'Hoang Van E', '1991-03-15', N'Nam', '0909876543', N'hoangvane', N'123456', 'e@gmail.com', N'Can Tho');


INSERT INTO NhaXuatBan (MaNXB, TenNXB, DiaChi, DienThoai) VALUES
(1, N'Nha Xuat Ban Tre', N'Hanoi', '0241234567'),
(2, N'Nha Xuat Ban Kim Dong', N'Ho Chi Minh', '0287654321'),
(3, N'Nha Xuat Ban Tre Em', N'Da Nang', '0236123456'),
(4, N'Nha Xuat Ban Van Hoa', N'Hai Phong', '0225345678'),
(5, N'Nha Xuat Ban Phuong Nam', N'Can Tho', '0298765432');

INSERT INTO ChuDe (MaChuDe, TenChuDe) VALUES
(1, N'Truyen Ngan'),
(2, N'Tieu Thuyet'),
(3, N'Tam Ly'),
(4, N'Khoa Hoc'),
(5, N'Tu Dien');

INSERT INTO Sach (MaSach, TenSach, GiaBan, MoTa, NgayCapNhat, AnhBia, SoLuongTon, MaChuDe, MaNXB) VALUES
(1, N'Sach 1', 100000, N'Mo ta sach 1', '2025-01-01', 'sach1.jpg', 10, 1, 1),
(2, N'Sach 2', 150000, N'Mo ta sach 2', '2025-01-02', 'sach2.jpg', 5, 2, 2),
(3, N'Sach 3', 120000, N'Mo ta sach 3', '2025-01-03', 'sach3.jpg', 8, 3, 3),
(4, N'Sach 4', 200000, N'Mo ta sach 4', '2025-01-04', 'sach4.jpg', 3, 4, 4),
(5, N'Sach 5', 180000, N'Mo ta sach 5', '2025-01-05', 'sach5.jpg', 7, 5, 5);
INSERT INTO Sach (MaSach, TenSach, GiaBan, MoTa, NgayCapNhat, AnhBia, SoLuongTon, MaChuDe, MaNXB) VALUES
(6, N'Sach 6', 100000, N'Mo ta sach 6', '2025-01-01', 'sach6.jpg', 10, 1, 1)

INSERT INTO DonHang (MaDonHang, NgayDat, NgayGiao, DaThanhToan, TinhTrangGiaoHang, MaKH) VALUES
(1, '2025-10-01', '2025-10-05', 1, N'Đã giao', 1),
(2, '2025-10-02', '2025-10-06', 0, N'Chưa giao', 2),
(3, '2025-10-03', '2025-10-07', 1, N'Đã giao', 3),
(4, '2025-10-04', '2025-10-08', 0, N'Chưa giao', 4),
(5, '2025-10-05', '2025-10-09', 1, N'Đã giao', 5);

INSERT INTO ChiTietDonHang (MaDonHang, MaSach, SoLuong, DonGia) VALUES
(1, 1, 2, 100000),
(1, 2, 1, 150000),
(2, 3, 1, 120000),
(3, 4, 2, 200000),
(4, 5, 1, 180000);

INSERT INTO TacGia (MaTacGia, TenTacGia, DiaChi, TieuSu, DienThoai) VALUES
(1, N'Nguyen Van A', N'Hanoi', N'Tieu su tac gia 1', '0912345678'),
(2, N'Tran Thi B', N'Ho Chi Minh', N'Tieu su tac gia 2', '0987654321'),
(3, N'Le Van C', N'Da Nang', N'Tieu su tac gia 3', '0911223344'),
(4, N'Pham Thi D', N'Hai Phong', N'Tieu su tac gia 4', '0933445566'),
(5, N'Hoang Van E', N'Can Tho', N'Tieu su tac gia 5', '0909876543');

INSERT INTO ThamGia (MaSach, MaTacGia, VaiTro, ViTri) VALUES
(1, 1, N'Tac gia chinh', N'Trang bia'),
(2, 2, N'Tac gia chinh', N'Trang bia'),
(3, 3, N'Tac gia chinh', N'Trang bia'),
(4, 4, N'Tac gia chinh', N'Trang bia'),
(5, 5, N'Tac gia chinh', N'Trang bia');
