create database marketing;
use marketing;

DROP TABLE CUSTOMERS;

CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);

ALTER TABLE CUSTOMERS MODIFY  CustomerID INT AUTO_INCREMENT;

ALTER TABLE CUSTOMERS MODIFY FullName VARCHAR(100) NOT NULL ;

ALTER TABLE CUSTOMERS MODIFY Email VARCHAR(100) NOT NULL UNIQUE ;

ALTER TABLE CUSTOMERS MODIFY Age INT UNSIGNED CHECK(Age >= 18);

Select * FROM CUSTOMERS;

-- CustomerID INT AUTO_INCREMENT PRIMARY KEY thêm ràng buộc là id tự tăng trách việc tự nhập ID dễ bị trùng hoặc sai.
-- FullName VARCHAR(100) NOT NULL ràng buộc thêm không được để trống
-- Email VARCHAR(100) NOT NULL ràng buộc thêm không được để trống và khách hàng không được trùng email, nhiều khách hàng không thể dùng chung 1 email
-- Age INT UNSIGNED CHECK(Age > 0) ràng buộc thêm khi nhập tuổi không bị âm và lớn hơn 18 tuổi