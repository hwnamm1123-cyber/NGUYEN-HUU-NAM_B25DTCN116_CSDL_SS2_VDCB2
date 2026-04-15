CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY,
    fullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT 
);

-- email phải not null và không được trùng
ALTER TABLE CUSTOMERS 
MODIFY Email VARCHAR(100) NOT NULL,
ADD CONSTRAINT UC_Email UNIQUE (Email); 

-- kiểm tra tuổi > 0
ALTER TABLE CUSTOMERS 
ADD CONSTRAINT CHK_Age CHECK (Age > 0 AND Age < 120);

-- xử lí luôn có tên
ALTER TABLE CUSTOMERS 
MODIFY FullName VARCHAR(100) NOT NULL;
