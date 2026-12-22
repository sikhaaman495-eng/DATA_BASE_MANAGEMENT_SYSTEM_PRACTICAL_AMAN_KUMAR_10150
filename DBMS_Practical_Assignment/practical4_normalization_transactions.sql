-- Practical 4: Normalization and Transaction Management
CREATE DATABASE IF NOT EXISTS online_shopping_db;
USE online_shopping_db;

CREATE TABLE CUSTOMER (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50) NOT NULL,
    Customer_Address VARCHAR(150) NOT NULL
);

CREATE TABLE PRODUCT (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL CHECK (Stock >= 0)
);

CREATE TABLE ORDERS (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Order_Date DATE NOT NULL,
    FOREIGN KEY (Customer_ID) REFERENCES CUSTOMER(Customer_ID)
);

CREATE TABLE ORDER_ITEM (
    Order_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES ORDERS(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES PRODUCT(Product_ID)
);

INSERT INTO CUSTOMER VALUES
(1,'Ani','Patna'),(2,'Rahul','Delhi');

INSERT INTO PRODUCT VALUES
(101,'Laptop',55000.00,10),
(102,'Mouse',799.00,50),
(103,'Keyboard',1499.00,30);

INSERT INTO ORDERS VALUES
(1001,1,'2026-12-15'),(1002,2,'2026-12-16');

INSERT INTO ORDER_ITEM VALUES
(1001,101,1),(1001,102,2),(1002,103,1);

SELECT o.Order_ID, c.Customer_Name, p.Product_Name, oi.Quantity, p.Price
FROM ORDERS o
JOIN CUSTOMER c ON o.Customer_ID = c.Customer_ID
JOIN ORDER_ITEM oi ON o.Order_ID = oi.Order_ID
JOIN PRODUCT p ON oi.Product_ID = p.Product_ID;

-- Purchase transaction: create order and reduce stock together
START TRANSACTION;
INSERT INTO ORDERS VALUES (1003, 1, '2026-12-20');
INSERT INTO ORDER_ITEM VALUES (1003, 102, 1);
UPDATE PRODUCT SET Stock = Stock - 1 WHERE Product_ID = 102;
COMMIT;

-- SAVEPOINT and ROLLBACK demonstration
START TRANSACTION;
UPDATE PRODUCT SET Stock = Stock - 5 WHERE Product_ID = 103;
SAVEPOINT stock_updated;
UPDATE PRODUCT SET Price = 1 WHERE Product_ID = 103;
ROLLBACK TO stock_updated;
COMMIT;

SELECT * FROM PRODUCT;
SELECT * FROM ORDERS;
SELECT * FROM ORDER_ITEM;
