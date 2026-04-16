-- GIẢ ĐỊNH
-- Bảng: CART_ITEMS (CartID, ProductID, Quantity, AddedDate)
-- XỬ LÝ BẪY DỮ LIỆU
-- Quantity âm hoặc = 0
-- Không cho thêm hoặc cập nhật
-- Có thể kiểm tra bằng điều kiện > 0

-- Add trùng sản phẩm
-- Nếu đã tồn tại thì tăng số lượng
-- Nếu chưa có thì thêm mới

-- ADD TO CART

INSERT INTO CART_ITEMS (CartID, ProductID, Quantity, AddedDate)
VALUES (1, 101, 1, NOW())
ON DUPLICATE KEY UPDATE 
Quantity = Quantity + VALUES(Quantity);
-- VIEW CART

SELECT *
FROM CART_ITEMS
WHERE CartID = 1;

-- UPDATE QUANTITY
UPDATE CART_ITEMS
SET Quantity = 5
WHERE CartID = 1 
AND ProductID = 101
AND 5 > 0;
-- REMOVE ITEM
DELETE FROM CART_ITEMS
WHERE CartID = 1 
AND ProductID = 101;
