CREATE DATABASE session3_btvn05;
USE session3_btvn05;

CREATE TABLE CART_ITEMS (
    CartID INT,
    ProductID INT,
    Quantity INT CHECK (Quantity >= 0), -- Ràng buộc không cho số âm
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (CartID, ProductID),
    FOREIGN KEY (CartID) REFERENCES CARTS(CartID),
    FOREIGN KEY (ProductID) REFERENCES PRODUCTS(ProductID)
);
-- Nếu sản phẩm chưa có trong giỏ → thêm mới
INSERT INTO CART_ITEMS (CartID, ProductID, Quantity)
VALUES (@CartID, @ProductID, @Quantity)
ON DUPLICATE KEY UPDATE Quantity = Quantity + @Quantity;
SELECT ci.ProductID, p.ProductName, ci.Quantity, ci.AddedDate
FROM CART_ITEMS ci
JOIN PRODUCTS p ON ci.ProductID = p.ProductID
WHERE ci.CartID = @CartID;
UPDATE CART_ITEMS
SET Quantity = @NewQuantity
WHERE CartID = @CartID AND ProductID = @ProductID AND @NewQuantity >= 0;
DELETE FROM CART_ITEMS
WHERE CartID = @CartID AND ProductID = @ProductID;
