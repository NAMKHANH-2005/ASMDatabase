-- Create Database
CREATE DATABASE StoreX_SalesManagement;
GO

USE StoreX_SalesManagement;
GO

-- 1. PRODUCTS TABLE
CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductCode NVARCHAR(50) UNIQUE NOT NULL,
    ProductName NVARCHAR(200) NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,
    ImagePath NVARCHAR(500) NULL
);

-- 2. EMPLOYEES TABLE
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    EmployeeCode NVARCHAR(50) UNIQUE NOT NULL,
    EmployeeName NVARCHAR(200) NOT NULL,
    Position NVARCHAR(100) NULL,
    Username NVARCHAR(50) UNIQUE NOT NULL,
    Password NVARCHAR(255) NOT NULL,
    Role NVARCHAR(20) NOT NULL,
    IsFirstLogin BIT DEFAULT 1
);

-- 3. CUSTOMERS TABLE
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    CustomerCode NVARCHAR(50) UNIQUE NOT NULL,
    CustomerName NVARCHAR(200) NOT NULL,
    Phone NVARCHAR(20) NULL,
    Address NVARCHAR(500) NULL
);

-- 4. IMPORT ORDERS TABLE
CREATE TABLE ImportOrders (
    ImportID INT PRIMARY KEY IDENTITY(1,1),
    ImportDate DATETIME NOT NULL DEFAULT GETDATE(),
    EmployeeID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    ImportPrice DECIMAL(18,2) NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 5. SALES ORDERS TABLE
CREATE TABLE SalesOrders (
    SalesID INT PRIMARY KEY IDENTITY(1,1),
    SalesDate DATETIME NOT NULL DEFAULT GETDATE(),
    EmployeeID INT NOT NULL,
    CustomerID INT NULL,
    TotalAmount DECIMAL(18,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 6. SALES ORDER DETAILS TABLE
CREATE TABLE SalesOrderDetails (
    DetailID INT PRIMARY KEY IDENTITY(1,1),
    SalesID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    FOREIGN KEY (SalesID) REFERENCES SalesOrders(SalesID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
ALTER TABLE ImportOrders
ADD Notes NVARCHAR(500) NULL;

INSERT INTO Employees (EmployeeCode, EmployeeName, Position, Username, Password, Role, IsFirstLogin) VALUES
('NV007', N'Nguyễn Văn Admin2', N'Quản trị viên', 'admin2', '123456', 'admin', 1)
('NV001', N'Nguyễn Văn Admin', N'Quản trị viên', 'admin', '123456', 'admin', 1),
('NV007', N'Nguyễn Văn Admin2', N'Quản trị viên', 'admin', '123456', 'admin', 1)
('NV002', N'Trần Thị Sales 1', N'Nhân viên bán hàng', 'sales01', '123456', 'sales', 1),
('NV003', N'Lê Văn Sales 2', N'Nhân viên bán hàng', 'sales02', '123456', 'sales', 1),
('NV004', N'Phạm Văn Warehouse', N'Nhân viên kho', 'warehouse01', '123456', 'warehouse', 1),
('NV005', N'Hoàng Thị Warehouse 2', N'Nhân viên kho', 'warehouse02', '123456', 'warehouse', 1),
('NV006', N'Hoàng Thị Warehouse 44', N'Nhân viên kho', 'warehouse03', '123456', 'warehouse', 1);

-- INSERT PRODUCTS
INSERT INTO Products (ProductCode, ProductName, Price, Quantity, ImagePath) VALUES
('SP001', N'Laptop Dell Inspiron 15 3000', 15000000, 50, '/images/laptop-dell-inspiron.jpg'),
('SP002', N'Laptop HP Pavilion 14', 18000000, 30, '/images/laptop-hp-pavilion.jpg'),
('SP003', N'Laptop Lenovo ThinkPad E14', 20000000, 25, '/images/laptop-lenovo-thinkpad.jpg'),
('SP004', N'Laptop Asus VivoBook 15', 12000000, 40, '/images/laptop-asus-vivobook.jpg'),
('SP005', N'Laptop Acer Aspire 5', 14000000, 35, '/images/laptop-acer-aspire.jpg'),
('SP006', N'Chuột Logitech MX Master 3', 2000000, 100, '/images/mouse-logitech-mx.jpg'),
('SP007', N'Chuột Razer DeathAdder V2', 1500000, 80, '/images/mouse-razer.jpg'),
('SP008', N'Bàn phím Keychron K2', 2500000, 60, '/images/keyboard-keychron.jpg'),
('SP009', N'Bàn phím Corsair K70 RGB', 3500000, 40, '/images/keyboard-corsair.jpg'),
('SP010', N'Tai nghe Sony WH-1000XM4', 7000000, 45, '/images/headphone-sony.jpg'),
('SP011', N'Tai nghe Bose QC35 II', 6500000, 50, '/images/headphone-bose.jpg'),
('SP012', N'Màn hình LG UltraWide 34"', 12000000, 20, '/images/monitor-lg-34.jpg'),
('SP013', N'Màn hình Dell 27" 4K', 10000000, 25, '/images/monitor-dell-27.jpg'),
('SP014', N'Màn hình Samsung 24" FHD', 4000000, 60, '/images/monitor-samsung-24.jpg'),
('SP015', N'SSD Samsung 970 EVO 1TB', 3000000, 70, '/images/ssd-samsung-970.jpg'),
('SP016', N'SSD WD Blue 500GB', 1500000, 90, '/images/ssd-wd-blue.jpg'),
('SP017', N'RAM Corsair 16GB DDR4', 2000000, 100, '/images/ram-corsair-16gb.jpg'),
('SP018', N'RAM Kingston 8GB DDR4', 1000000, 120, '/images/ram-kingston-8gb.jpg'),
('SP019', N'Webcam Logitech C920', 2000000, 50, '/images/webcam-logitech.jpg'),
('SP020', N'Loa Bluetooth JBL Charge 4', 3500000, 40, '/images/speaker-jbl.jpg');

-- INSERT CUSTOMERS
INSERT INTO Customers (CustomerCode, CustomerName, Phone, Address) VALUES
('KH001', N'Nguyễn Văn A', '0901234567', N'123 Lê Lợi, Quận 1, TP.HCM'),
('KH002', N'Trần Thị B', '0912345678', N'456 Nguyễn Huệ, Quận 1, TP.HCM'),
('KH003', N'Lê Văn C', '0923456789', N'789 Trần Hưng Đạo, Quận 5, TP.HCM'),
('KH004', N'Phạm Thị D', '0934567890', N'321 Võ Văn Tần, Quận 3, TP.HCM'),
('KH005', N'Hoàng Văn E', '0945678901', N'654 Hai Bà Trưng, Quận 3, TP.HCM'),
('KH006', N'Vũ Thị F', '0956789012', N'987 Cách Mạng Tháng 8, Quận 10, TP.HCM'),
('KH007', N'Đỗ Văn G', '0967890123', N'147 Lý Thường Kiệt, Quận 10, TP.HCM'),
('KH008', N'Bùi Thị H', '0978901234', N'258 Nguyễn Thị Minh Khai, Quận 1, TP.HCM'),
('KH009', N'Mai Văn I', '0989012345', N'369 Phan Xích Long, Phú Nhuận, TP.HCM'),
('KH010', N'Chu Thị K', '0990123456', N'741 Hoàng Sa, Quận 3, TP.HCM');

-- INSERT IMPORT ORDERS (Warehouse đã nhập hàng)
INSERT INTO ImportOrders (ImportDate, EmployeeID, ProductID, Quantity, ImportPrice, Notes) VALUES
-- Nhập hàng tháng trước
('2024-10-15 08:30:00', 4, 1, 30, 13000000, N'Nhập laptop Dell đợt 1'),
('2024-10-15 08:35:00', 4, 2, 20, 16000000, N'Nhập laptop HP đợt 1'),
('2024-10-15 09:00:00', 4, 6, 50, 1500000, N'Nhập chuột Logitech'),
('2024-10-15 09:15:00', 4, 8, 40, 2000000, N'Nhập bàn phím Keychron'),
('2024-10-20 10:00:00', 5, 10, 30, 6000000, N'Nhập tai nghe Sony'),
('2024-10-20 10:30:00', 5, 12, 15, 10000000, N'Nhập màn hình LG'),
-- Nhập hàng tuần trước
('2024-11-10 14:00:00', 4, 3, 15, 18000000, N'Nhập laptop Lenovo'),
('2024-11-10 14:30:00', 4, 15, 50, 2500000, N'Nhập SSD Samsung'),
('2024-11-12 09:00:00', 5, 17, 70, 1800000, N'Nhập RAM Corsair'),
('2024-11-15 11:00:00', 4, 19, 30, 1800000, N'Nhập webcam Logitech');

-- INSERT SALES ORDERS (Sales đã bán hàng)
INSERT INTO SalesOrders (SalesDate, EmployeeID, CustomerID, TotalAmount) VALUES
-- Đơn hàng tháng 10
('2024-10-18 10:30:00', 2, 1, 0),  -- SalesID = 1
('2024-10-19 14:20:00', 3, 2, 0),  -- SalesID = 2
('2024-10-22 09:15:00', 2, 3, 0),  -- SalesID = 3
('2024-10-25 16:40:00', 3, 4, 0),  -- SalesID = 4
-- Đơn hàng tháng 11
('2024-11-05 11:00:00', 2, 5, 0),  -- SalesID = 5
('2024-11-08 13:30:00', 3, 6, 0),  -- SalesID = 6
('2024-11-12 10:15:00', 2, 1, 0),  -- SalesID = 7 (khách cũ mua lại)
('2024-11-15 15:20:00', 3, 7, 0),  -- SalesID = 8
('2024-11-18 09:45:00', 2, 8, 0),  -- SalesID = 9
('2024-11-20 14:00:00', 3, 2, 0);  -- SalesID = 10 (khách cũ mua lại)

-- INSERT SALES ORDER DETAILS
INSERT INTO SalesOrderDetails (SalesID, ProductID, Quantity, Price) VALUES
-- Hóa đơn 1 (SalesID=1): Khách mua laptop + chuột
(1, 1, 1, 15000000),
(1, 6, 1, 2000000),
-- Hóa đơn 2 (SalesID=2): Khách mua laptop + tai nghe
(2, 2, 1, 18000000),
(2, 10, 1, 7000000),
-- Hóa đơn 3 (SalesID=3): Khách mua màn hình + bàn phím
(3, 12, 1, 12000000),
(3, 8, 1, 2500000),
-- Hóa đơn 4 (SalesID=4): Khách mua nhiều phụ kiện
(4, 6, 2, 2000000),
(4, 8, 1, 2500000),
(4, 15, 1, 3000000),
-- Hóa đơn 5 (SalesID=5): Khách mua laptop
(5, 3, 1, 20000000),
-- Hóa đơn 6 (SalesID=6): Khách mua màn hình + RAM
(6, 13, 1, 10000000),
(6, 17, 2, 2000000),
-- Hóa đơn 7 (SalesID=7): Khách cũ mua thêm
(7, 19, 1, 2000000),
(7, 15, 1, 3000000),
-- Hóa đơn 8 (SalesID=8): Khách mua laptop + phụ kiện
(8, 4, 1, 12000000),
(8, 6, 1, 2000000),
(8, 8, 1, 2500000),
-- Hóa đơn 9 (SalesID=9): Khách mua tai nghe + loa
(9, 11, 1, 6500000),
(9, 20, 1, 3500000),
-- Hóa đơn 10 (SalesID=10): Khách cũ mua laptop cao cấp
(10, 3, 1, 20000000),
(10, 10, 1, 7000000);

-- UPDATE TotalAmount for SalesOrders (Tính tổng tiền cho mỗi hóa đơn)
UPDATE SalesOrders
SET TotalAmount = (
    SELECT SUM(Quantity * Price)
    FROM SalesOrderDetails
    WHERE SalesOrderDetails.SalesID = SalesOrders.SalesID
);

-- =============================================
-- VERIFICATION QUERIES
-- =============================================
PRINT '=== DATABASE CREATED SUCCESSFULLY ===';
PRINT '';
PRINT 'Total Employees: ' + CAST((SELECT COUNT(*) FROM Employees) AS VARCHAR);
PRINT 'Total Products: ' + CAST((SELECT COUNT(*) FROM Products) AS VARCHAR);
PRINT 'Total Customers: ' + CAST((SELECT COUNT(*) FROM Customers) AS VARCHAR);
PRINT 'Total Import Orders: ' + CAST((SELECT COUNT(*) FROM ImportOrders) AS VARCHAR);
PRINT 'Total Sales Orders: ' + CAST((SELECT COUNT(*) FROM SalesOrders) AS VARCHAR);
PRINT '';
PRINT '=== LOGIN ACCOUNTS ===';
PRINT 'Admin: username=admin, password=123456';
PRINT 'Sales 1: username=sales01, password=123456';
PRINT 'Sales 2: username=sales02, password=123456';
PRINT 'Warehouse 1: username=warehouse01, password=123456';
PRINT 'Warehouse 2: username=warehouse02, password=123456';

-- check role values and lengths
SELECT Username, Role, LEN(Role) AS RoleLength, DATALENGTH(Role) AS RoleBytes
FROM Employees
WHERE Username IN ('admin','sales01','sales02','warehouse01');

-- show hex/bytes of Role (helps find invisible chars)
SELECT Username, Role, CONVERT(varbinary(max), Role) AS RoleVarBinary
FROM Employees
WHERE Username IN ('sales01');

SELECT
    P.ProductCode,
    P.ProductName,
    SUM(SOD.Quantity) AS TotalSoldQuantity,
    SUM(SOD.Quantity * SOD.Price) AS TotalRevenue,
   
    ISNULL(AVG(IO.ImportPrice), 0) AS AverageImportPrice,
    SUM(SOD.Quantity * SOD.Price) - SUM(SOD.Quantity * ISNULL(AVG(IO.ImportPrice), 0)) AS GrossProfit
FROM
    Products P
INNER JOIN
    SalesOrderDetails SOD ON P.ProductID = SOD.ProductID
INNER JOIN
    SalesOrders SO ON SOD.SalesID = SO.SalesID
LEFT JOIN
    ImportOrders IO ON P.ProductID = IO.ProductID 
WHERE
    SO.SalesDate >= '2024-11-01 00:00:00' AND SO.SalesDate < '2024-12-01 00:00:00'
GROUP BY
    P.ProductCode, P.ProductName
ORDER BY
    TotalRevenue DESC;
