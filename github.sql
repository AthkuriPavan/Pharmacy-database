CREATE DATABASE PharmacyDB;
USE PharmacyDB;
CREATE TABLE Supplier(
    Supplier_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Phone VARCHAR(15)
);

CREATE TABLE Medicine(
    Medicine_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2),
    Stock INT,
    Expiry_Date DATE,
    Supplier_ID INT,
    FOREIGN KEY(Supplier_ID) REFERENCES Supplier(Supplier_ID)
);

CREATE TABLE Customer(
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Phone VARCHAR(15)
);

CREATE TABLE Employee(
    Employee_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Role VARCHAR(30)
);

CREATE TABLE Sale(
    Sale_ID INT PRIMARY KEY,
    Customer_ID INT,
    Employee_ID INT,
    Sale_Date DATE,
    FOREIGN KEY(Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY(Employee_ID) REFERENCES Employee(Employee_ID)
);

CREATE TABLE Sale_Details(
    Sale_ID INT,
    Medicine_ID INT,
    Quantity INT,
    PRIMARY KEY(Sale_ID, Medicine_ID),
    FOREIGN KEY(Sale_ID) REFERENCES Sale(Sale_ID),
    FOREIGN KEY(Medicine_ID) REFERENCES Medicine(Medicine_ID)
);
INSERT INTO Supplier VALUES
(1,'Apollo Pharma','9876543210'),
(2,'MedPlus Suppliers','9876501234'),
(3,'HealthCare Ltd','9123456780');

INSERT INTO Medicine VALUES
(101,'Paracetamol','Painkiller',25.00,100,'2027-05-20',1),
(102,'Amoxicillin','Antibiotic',80.00,60,'2027-02-15',2),
(103,'Cetirizine','Antiallergic',35.00,80,'2028-01-10',3),
(104,'Azithromycin','Antibiotic',120.00,40,'2027-08-12',1),
(105,'Omeprazole','Antacid',60.00,75,'2028-03-25',2);

INSERT INTO Customer VALUES
(1,'Ravi Kumar','9876543211'),
(2,'Srinadh','9876543212'),
(3,'Arjun Reddy','9876543213');

INSERT INTO Employee VALUES
(1,'Priya','Pharmacist'),
(2,'Kiran','Manager');

INSERT INTO Sale VALUES
(1001,1,1,'2026-08-10'),
(1002,2,1,'2026-08-10'),
(1003,3,2,'2026-08-11');

INSERT INTO Sale_Details VALUES
(1001,101,2),
(1001,103,1),
(1002,102,2),
(1002,105,1),
(1003,104,1);

SELECT * FROM Medicine;
SELECT * FROM Medicine WHERE Stock < 50;

SELECT * FROM Medicine
WHERE Expiry_Date < CURDATE();

SELECT m.Name, m.Category, m.Price, s.Name AS Supplier
FROM Medicine m
JOIN Supplier s ON m.Supplier_ID=s.Supplier_ID;

SELECT s.Sale_ID, SUM(m.Price*d.Quantity) AS Total
FROM Sale s
JOIN Sale_Details d ON s.Sale_ID=d.Sale_ID
JOIN Medicine m ON d.Medicine_ID=m.Medicine_ID
GROUP BY s.Sale_ID;

SELECT c.Name, m.Name AS Medicine, d.Quantity
FROM Customer c
JOIN Sale s ON c.Customer_ID=s.Customer_ID
JOIN Sale_Details d ON s.Sale_ID=d.Sale_ID
JOIN Medicine m ON d.Medicine_ID=m.Medicine_ID;