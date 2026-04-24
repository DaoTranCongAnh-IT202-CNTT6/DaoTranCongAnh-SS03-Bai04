CREATE DATABASE ss03_bai04;
USE ss03_bai04;

CREATE TABLE ORDERS(
OrderID INT PRIMARY KEY AUTO_INCREMENT,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18,2),
Status VARCHAR(20),
IsDelete TINYINT(1) DEFAULT 0
);

INSERT INTO orders(CustomerName, OrderDate, TotalAmount, Status, IsDelete)
VALUES 
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed', 0),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled', 1),
('Trần Thị B', '2023-05-20', 300000, 'Canceled', 1),
('Lê Văn C', '2024-01-05', 850000, 'Completed', 0);

SELECT * FROM orders 
WHERE IsDelete = 0
AND Status = 'Completed';