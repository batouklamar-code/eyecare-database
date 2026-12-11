-- EyeCare: queries
USE EyeCare;

-- 1. Show all tables
SELECT * FROM CUSTOMER;
SELECT * FROM PRODUCT;
SELECT * FROM ORDERS;
SELECT * FROM ORDER_PRODUCT;

-- 2. WHERE condition: customers whose phone starts with 0503
SELECT Customer_ID, First_Name, Last_Name, Phone
FROM CUSTOMER
WHERE Phone LIKE '0503%';

-- 3. Aggregate functions: number of orders and total spent per customer
SELECT Customer_ID,
       COUNT(*)         AS Total_Orders,
       SUM(Total_Price) AS Total_Amount
FROM ORDERS
GROUP BY Customer_ID;

-- 4. Average order value per customer
SELECT Customer_ID,
       AVG(Total_Price) AS Avg_Order_Value
FROM ORDERS
GROUP BY Customer_ID;

-- 5. Join across tables: who bought which product
SELECT C.First_Name, C.Last_Name, P.Brand, P.Type, P.Price
FROM CUSTOMER C
JOIN ORDERS O         ON C.Customer_ID = O.Customer_ID
JOIN ORDER_PRODUCT OP ON O.Order_ID = OP.Order_ID
JOIN PRODUCT P        ON OP.Product_ID = P.Product_ID;

-- 6. Subquery: orders above the average order price
SELECT Order_ID, Total_Price
FROM ORDERS
WHERE Total_Price > (
    SELECT AVG(Total_Price) FROM ORDERS
);

-- 7. View: a simple customer orders report
CREATE VIEW Customer_Orders_View AS
SELECT C.First_Name, C.Last_Name, O.Order_ID, O.Total_Price
FROM CUSTOMER C
JOIN ORDERS O ON C.Customer_ID = O.Customer_ID;

SELECT * FROM Customer_Orders_View;
