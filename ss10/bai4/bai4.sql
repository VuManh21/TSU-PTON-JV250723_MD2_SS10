create database ss10_bai4;
use ss10_bai4;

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

ALTER TABLE Products
ADD COLUMN LastUpdated DATETIME;
CREATE TABLE ProductSummary (
    SummaryID INT PRIMARY KEY AUTO_INCREMENT,
    TotalQuantity INT
);

DELIMITER $$

CREATE TRIGGER AfterProductUpdateSummary
AFTER UPDATE ON Products
FOR EACH ROW
BEGIN
    UPDATE ProductSummary
    SET TotalQuantity = (SELECT SUM(quantity) FROM Products)
    WHERE SummaryID = 1;
END $$

DELIMITER ;