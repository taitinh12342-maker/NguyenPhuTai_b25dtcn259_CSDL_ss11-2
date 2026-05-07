CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);=
INSERT INTO Inventory VALUES
(10,'Khau trang y te N95',1000),
(11,'Gang tay vo trung',500),
(12,'Dung dich sat khuan',200);
DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //

DELIMITER ;
CALL AddInventory(10,-500);

SELECT * FROM Inventory;
DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_count INT;
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than 0';
    END IF;
    SELECT COUNT(*)
    INTO v_count
    FROM Inventory
    WHERE item_id = p_item_id;

    IF v_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Item does not exist';
    END IF;

    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;

END //

DELIMITER ;
CALL AddInventory(10,100);
SELECT * FROM Inventory;