create database ss10_bai1;
use ss10_bai1;

-- Tạo bảng Products
CREATE TABLE Products (
    productID INT PRIMARY KEY AUTO_INCREMENT,
    productName VARCHAR(100),
    quantity INT
);

-- Tạo bảng InventoryChanges
CREATE TABLE InventoryChanges (
    changeID INT PRIMARY KEY AUTO_INCREMENT,
    productID INT NOT NULL,
    oldQuantity INT,
    newQuantity INT,
    changeDate DATETIME,
    FOREIGN KEY (productID) REFERENCES Products(productID)
);
INSERT INTO Products (productName, quantity)
VALUES
('iPhone 15', 50),
('MacBook Air', 30),
('iPad Pro', 40),
('Apple Watch', 25);
INSERT INTO InventoryChanges (productID, oldQuantity, newQuantity, changeDate)
VALUES
(1, 50, 60, NOW()),   -- iPhone 15: tăng từ 50 → 60
(2, 30, 28, NOW()),   -- MacBook Air: giảm từ 30 → 28
(3, 40, 45, NOW()),   -- iPad Pro: tăng từ 40 → 45
(4, 25, 20, NOW());    -- Apple Watch: giảm từ 25 → 20

DELIMITER $$

CREATE TRIGGER AfterProductUpdate
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    IF OLD.quantity <> NEW.quantity THEN
        INSERT INTO InventoryChanges (productID, oldQuantity, newQuantity, changeDate)
        VALUES (NEW.productID, OLD.quantity, NEW.quantity, NOW());
    END IF;
END $$

DELIMITER ;
   UPDATE Products
SET quantity = 70
WHERE productID = 1;
 
-- Kiểm tra bảng InventoryChanges để xem trigger có hoạt động không
SELECT * FROM InventoryChanges;