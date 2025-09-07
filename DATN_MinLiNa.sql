
-- TẠO LẠI DATABASE
CREATE DATABASE DATN_MinLiNa;
GO

-- SỬ DỤNG DATABASE MỚI
USE DATN_MinLiNa;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'DATN_TEAM_AE')
BEGIN
    ALTER DATABASE DATN_MinLiNa SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DATN_MinLiNa;
END
GO
DROP Table lien_he;
CREATE TABLE lien_he (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    ho_ten NVARCHAR(255),
    email NVARCHAR(255),
    tieu_de NVARCHAR(255),
    noi_dung NVARCHAR(MAX),
    da_xu_ly BIT NOT NULL DEFAULT 0,
    trang_thai NVARCHAR(50) NOT NULL DEFAULT 'CHUA_XU_LY',
    ngay_gui DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
select * from lien_he

INSERT INTO chat_lieu (deleted, ma_chat_lieu, ngay_sua, ngay_tao, nguoi_sua, nguoi_tao, trang_thai, ten_chat_lieu)
VALUES 
(0, 'CL-001', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Đang Hoạt Động', 'Cotton'),

(0, 'CL-002', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Đang Hoạt Động', 'Linen'),

(0, 'CL-003', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Đang Hoạt Động', 'Polyester'),

(0, 'CL-004', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Đang Hoạt Động', 'Silk'),

(0, 'CL-005', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Đang Hoạt Động', 'Denim');
DELETE FROM danh_muc
WHERE ma_danh_muc IN ('DM-001', 'DM-002', 'DM-003', 'DM-004', 'DM-005');


INSERT INTO danh_muc (deleted, ma_danh_muc, ngay_sua, ngay_tao, nguoi_sua, nguoi_tao, ten_danh_muc, trang_thai)
VALUES
(0, 'DM-001', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Danh mục 1', N'Đang Hoạt Động'),
(0, 'DM-002', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Danh mục 2', N'Đang Hoạt Động'),
(0, 'DM-003', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Danh mục 3', N'Đang Hoạt Động'),
(0, 'DM-004', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Danh mục 4', N'Ngừng Hoạt Động'),
(0, 'DM-005', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Danh mục 5', N'Đang Hoạt Động');

DELETE FROM kich_thuoc
WHERE ma_kich_thuoc IN ('KT-S', 'KT-M', 'KT-L');
INSERT INTO kich_thuoc (deleted, ma_kich_thuoc, ngay_sua, ngay_tao, nguoi_sua, nguoi_tao, ten_kich_thuoc, trang_thai)
VALUES
(0, 'KT-S', '2025-06-29', '2025-06-29', 'admin', 'admin', 'S', N'Đang Hoạt Động'),
(0, 'KT-M', '2025-06-29', '2025-06-29', 'admin', 'admin', 'M', N'Đang Hoạt Động'),
(0, 'KT-L', '2025-06-29', '2025-06-29', 'admin', 'admin', 'L', N'Đang Hoạt Động');
DELETE FROM mau_sac
WHERE ma_mau_sac IN ('MS-001', 'MS-002', 'MS-003','MS-004', 'MS-005', 'MS-006','MS-007', 'MS-008', 'MS-009','MS-010', 'MS-011', 'MS-012','MS-013', 'MS-014', 'MS-015','MS-016');
INSERT INTO mau_sac (deleted, ma_mau_sac, ngay_sua, ngay_tao, nguoi_sua, nguoi_tao, ten_mau_sac, trang_thai)
VALUES
(0, 'MS-001', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Xanh họa tiết', N'Đang Hoạt Động'),
(0, 'MS-002', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Be hoa', N'Đang Hoạt Động'),
(0, 'MS-003', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Nâu nhạt', N'Đang Hoạt Động'),
(0, 'MS-004', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Kem', N'Đang Hoạt Động'),
(0, 'MS-005', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Kẻ xanh', N'Đang Hoạt Động'),
(0, 'MS-006', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Xanh', N'Đang Hoạt Động'),
(0, 'MS-007', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Vàng', N'Đang Hoạt Động'),
(0, 'MS-008', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Hồng', N'Đang Hoạt Động'),
(0, 'MS-009', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Đỏ', N'Đang Hoạt Động'),
(0, 'MS-010', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Trắng', N'Đang Hoạt Động'),
(0, 'MS-011', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Trắng kem', N'Đang Hoạt Động'),
(0, 'MS-012', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Sọc xanh', N'Đang Hoạt Động'),
(0, 'MS-013', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Đen', N'Đang Hoạt Động'),
(0, 'MS-014', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Nâu', N'Đang Hoạt Động'),
(0, 'MS-015', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Xanh rêu', N'Đang Hoạt Động'),
(0, 'MS-016', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Be', N'Đang Hoạt Động');

DELETE FROM san_pham_chi_tiet
WHERE id_mau_sac IN (
    SELECT id FROM mau_sac
    WHERE ma_mau_sac IN ('MS-001','MS-002','MS-003','MS-004','MS-005',
                         'MS-006','MS-007','MS-008','MS-009','MS-010',
                         'MS-011','MS-012','MS-013','MS-014','MS-015','MS-016')
);

DELETE FROM mau_sac
WHERE ma_mau_sac IN ('MS-001','MS-002','MS-003','MS-004','MS-005',
                     'MS-006','MS-007','MS-008','MS-009','MS-010',
                     'MS-011','MS-012','MS-013','MS-014','MS-015','MS-016');


INSERT INTO thuong_hieu (deleted, ma_thuong_hieu, ngay_sua, ngay_tao, nguoi_sua, nguoi_tao, ten_thuong_hieu, trang_thai)
VALUES
(0, 'TH-001', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Marila''s', N'Đang Hoạt Động'),
(0, 'TH-002', '2025-06-29', '2025-06-29', 'admin', 'admin', N'NK Fashion', N'Đang Hoạt Động'),
(0, 'TH-003', '2025-06-29', '2025-06-29', 'admin', 'admin', N'BRIYO', N'Đang Hoạt Động'),
(0, 'TH-004', '2025-06-29', '2025-06-29', 'admin', 'admin', N'TOLI', N'Đang Hoạt Động'),
(0, 'TH-005', '2025-06-29', '2025-06-29', 'admin', 'admin', N'UK Fashion', N'Đang Hoạt Động'),
(0, 'TH-006', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Charme CH', N'Đang Hoạt Động'),
(0, 'TH-007', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Lavender', N'Đang Hoạt Động'),
(0, 'TH-008', '2025-06-29', '2025-06-29', 'admin', 'admin', N'YAME', N'Đang Hoạt Động'),
(0, 'TH-009', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Oxatyl', N'Đang Hoạt Động'),
(0, 'TH-010', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Tuấn hưng Style', N'Đang Hoạt Động'),
(0, 'TH-011', '2025-06-29', '2025-06-29', 'admin', 'admin', N'CANO CLOTHING', N'Đang Hoạt Động'),
(0, 'TH-012', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Mio Lady', N'Đang Hoạt Động'),
(0, 'TH-013', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Kymie', N'Đang Hoạt Động');

INSERT INTO xuat_xu (deleted, ma_xuat_xu, ngay_sua, ngay_tao, nguoi_sua, nguoi_tao, quoc_gia, trang_thai)
VALUES
(0, 'XX-001', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Việt Nam', N'Đang Hoạt Động'),
(0, 'XX-002', '2025-06-29', '2025-06-29', 'admin', 'admin', N'Hàn Quốc', N'Đang Hoạt Động');
-- Cập nhật sản phẩm sang thương hiệu khác (ví dụ id_thuong_hieu = 1 là mặc định)
UPDATE san_pham
SET id_thuong_hieu = 1
WHERE id_thuong_hieu IN (
    SELECT id FROM thuong_hieu 
    WHERE ma_thuong_hieu IN (
        'TH-001','TH-002','TH-003','TH-004','TH-005',
        'TH-006','TH-007','TH-008','TH-009','TH-010',
        'TH-011','TH-012','TH-013'
    )
);

-- Sau đó mới xóa thương hiệu
DELETE FROM thuong_hieu
WHERE ma_thuong_hieu IN (
    'TH-001','TH-002','TH-003','TH-004','TH-005',
    'TH-006','TH-007','TH-008','TH-009','TH-010',
    'TH-011','TH-012','TH-013'
);
-- Ví dụ: chuyển tất cả sản phẩm dùng XX-001, XX-002 về id_xuat_xu = 1 (giả sử là "mặc định")
UPDATE san_pham
SET id_xuat_xu = 1
WHERE id_xuat_xu IN (
    SELECT id FROM xuat_xu WHERE ma_xuat_xu IN ('XX-001','XX-002')
);

-- Sau đó mới xóa xuất xứ
DELETE FROM xuat_xu
WHERE ma_xuat_xu IN ('XX-001','XX-002');


select * from chat_lieu
select * from xuat_xu
select * from lien_he
select * from kich_thuoc
select * from thuong_hieu
select * from danh_muc