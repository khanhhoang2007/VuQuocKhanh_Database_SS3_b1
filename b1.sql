CREATE DATABASE ss3_b1;
USE ss3_b1;

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

-- Lỗi: thiếu WHERE → cập nhật toàn bộ bảng
-- UPDATE PRODUCTS
-- SET OriginalPrice = OriginalPrice * 0.9;

-- Sửa đúng: chỉ giảm giá sản phẩm thuộc Electronics
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';

-- Kết luận:
-- Thiếu WHERE → cập nhật toàn bộ dữ liệu