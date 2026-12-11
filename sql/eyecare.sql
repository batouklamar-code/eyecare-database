-- EyeCare: optical shop database (MySQL)
-- Database Systems course project, Umm Al-Qura University

CREATE DATABASE IF NOT EXISTS EyeCare;
USE EyeCare;

DROP TABLE IF EXISTS ORDER_PRODUCT;
DROP TABLE IF EXISTS ORDERS;
DROP TABLE IF EXISTS PRODUCT;
DROP TABLE IF EXISTS CUSTOMER;

-- ---------- Tables ----------

CREATE TABLE CUSTOMER (
    Customer_ID INT PRIMARY KEY,
    First_Name  VARCHAR(50) NOT NULL,
    Last_Name   VARCHAR(50) NOT NULL,
    Phone       VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE PRODUCT (
    Product_ID INT PRIMARY KEY,
    Brand      VARCHAR(50) NOT NULL,
    Type       VARCHAR(20) NOT NULL,      -- 'Medical' or 'Sunglasses'
    Price      DECIMAL(10,2) NOT NULL
);

CREATE TABLE ORDERS (
    Order_ID     INT PRIMARY KEY,
    Order_Date   DATE NOT NULL,
    Total_Price  DECIMAL(10,2) NOT NULL,
    Customer_ID  INT NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES CUSTOMER(Customer_ID)
);

-- Many-to-many link between orders and products
CREATE TABLE ORDER_PRODUCT (
    Order_ID   INT NOT NULL,
    Product_ID INT NOT NULL,
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES ORDERS(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES PRODUCT(Product_ID)
);

-- ---------- Sample data ----------

INSERT INTO CUSTOMER (Customer_ID, First_Name, Last_Name, Phone) VALUES
(1, 'Reem',  'Khalid',  '0501111111'),
(2, 'Dana',  'Saeed',   '0502222222'),
(3, 'Lina',  'Omar',    '0503333333'),
(4, 'Sara',  'Ali',     '0504444444'),
(5, 'Nora',  'Ahmed',   '0505555555');

INSERT INTO PRODUCT VALUES
(101, 'Ray-Ban', 'Sunglasses', 450.00),
(102, 'Essilor', 'Medical',    650.00),
(103, 'Gucci',   'Sunglasses', 900.00),
(104, 'Oakley',  'Sunglasses', 700.00),
(105, 'Zeiss',   'Medical',    500.00);

INSERT INTO ORDERS VALUES
(1001, '2026-04-10', 450.00, 1),
(1002, '2026-04-11', 650.00, 2),
(1003, '2026-04-12', 900.00, 3),
(1004, '2026-04-13', 700.00, 4),
(1005, '2026-04-14', 500.00, 5);

INSERT INTO ORDER_PRODUCT VALUES
(1001, 101),
(1002, 102),
(1003, 103),
(1004, 104),
(1005, 105);
