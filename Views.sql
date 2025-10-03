USE EcommerceDB;
GO

------------------------------------------------------------
-- 1. Create Views
------------------------------------------------------------

-- View 1: Customer Orders Summary
CREATE VIEW CustomerOrders AS
SELECT c.customer_id, c.first_name, c.last_name, 
       o.order_id, o.status, o.total_amount
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

-- View 2: Product Sales Summary
CREATE VIEW ProductSales AS
SELECT p.product_id, p.product_name, 
       SUM(oi.quantity) AS total_quantity_sold, 
       SUM(oi.price * oi.quantity) AS total_revenue
FROM Products p
JOIN OrderItems oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

-- View 3: Customer Reviews
CREATE VIEW CustomerReviews AS
SELECT c.first_name, c.last_name, 
       p.product_name, r.rating, r.review_text
FROM Reviews r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Products p ON r.product_id = p.product_id;

------------------------------------------------------------
-- 2. Using Views
------------------------------------------------------------

-- Get all orders with customer details
SELECT * FROM CustomerOrders;

-- Find top-selling products
SELECT * FROM ProductSales
ORDER BY total_quantity_sold DESC;

-- Get reviews with customer names
SELECT * FROM CustomerReviews;

------------------------------------------------------------
-- 3. Update and Drop Views
------------------------------------------------------------

-- Update an existing view (ALTER)
ALTER VIEW CustomerOrders AS
SELECT c.customer_id, c.first_name, c.last_name, 
       o.order_id, o.status, o.total_amount, o.order_date
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

-- Drop a view
DROP VIEW CustomerReviews;
