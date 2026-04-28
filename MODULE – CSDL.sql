CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE Product ( 
  product_id VARCHAR(10) PRiMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  manufacturer VARCHAR (100),
  price DECIMAL (12,2),
  stock_quantity INT
);

CREATE TABLE Customer (  
  customer_id VARCHAR(10) PRiMARY KEY,
  full_name VARCHAR(255),
  email VARCHAR (255),
  phone VARCHAR (20),
  address TEXT
);

CREATE TABLE Orders (  
  order_id VARCHAR(10) PRiMARY KEY,
  order_date DATE,
  total_amount DECIMAL (12,2),
  customer_id VARCHAR (10),
  FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Orders_Detail (  
  order_id VARCHAR(10),
  product_id VARCHAR(10),
  quantity INT,
  price_at_order DECIMAL(12,3),
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

ALTER TABLE Orders
ADD note TEXT;

ALTER TABLE Product
CHANGE manufacturter nha_san_xuat VARCHAR(100);

DROP TABLE Order_Detail;
DROP TABLE Orders;

INSERT INTO Product VALUES
('P001','MACBOOK Air M2','Apple',2500000,10),
('P002','Iphone 16','Apple',2000000,15),
('P003','Galaxy S24','Samsung',2700000,20),
('P004','SSD Samsung','Samsung',2500000,30),
('P005','Airposd','Apple',1000000,50);

INSERT INTO Customer VALUES
('C001','Nguyen Van A','a@gmail.com','0901','HCM'),
('C002','Nguyen Van B','b@gmail.com',NULL,'HN'),
('C003','Nguyen Van C','c@gmail.com','0903','HCM'),
('C004','Nguyen Van D','d@gmail.com','0904','HCM'),
('C005','Nguyen Van E','e@gmail.com','0905','HN');

INSERT INTO Orders VALUES
('DH001','2026-03-05',45000000,'C001',NULL),
('DH002','2026-03-05',20000000,'C003',NULL),
('DH003','2026-03-05',18000000,'C004',NULL),
('DH004','2026-03-05',30000000,'C005',NULL),
('DH005','2026-03-05',15000000,'C001',NULL);

INSERT INTO Order_Deail VALUES
('DH001','P001',1,2500000),
('DH001','P002',1,2000000),
('DH002','P002',1,1500000),
('DH003','P003',1,3500000),
('DH004','P004',1,4500000);

UPDATE Product
SET price = price * 1.1
WHERE nha_san_xuat = 'Apple';

DELETE FROM Customer
WHERE phone IS NULL;





