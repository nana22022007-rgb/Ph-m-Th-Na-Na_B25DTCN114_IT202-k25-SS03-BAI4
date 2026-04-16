CREATE DATABASE SS03_BAI4;
USE SS03_BAI4;
CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY auto_increment,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
-- Giải pháp Soft Delete thường yêu cầu thêm cột này:
IsDeleted BIT DEFAULT 0
);
INSERT INTO ORDERS (CustomerName, OrderDate,TotalAmount,Status) 
VALUES
	('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
	('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
	('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
	('Lê Văn C', '2024-01-05', 850000, 'Completed');

UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

-- Truy vấn cho ứng dụng bán hàng
SELECT * FROM ORDERS WHERE IsDeleted = 0;
-- Truy vấn cho kế toán
SELECT * FROM ORDERS WHERE Status = 'Canceled';
