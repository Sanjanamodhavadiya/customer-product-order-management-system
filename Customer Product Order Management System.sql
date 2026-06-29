Question

Customer Product Order Management System

The system stores information about customers, products, and customer orders.

The Customer table stores customer details such as Name, Email, Phone Number, and City.
The Product table stores product details such as Product Name, Category, and Price.
The Orders table records which customer purchased which product, along with the Quantity, Order Date, and Total Amount.

The company wants to generate an invoice that displays:

Customer Name
Product Name
Product Price
Quantity Purchased
Total Amount
Order Date

The company administration wants to generate reports such as:

Display list of all customers.
Display list of all available product names.
Display total products purchased by each customer.
Display quantity of each product purchased by a particular customer.
Display customer invoice showing customer name, product name, quantity, price, and total amount.
Display customers who purchased products worth more than ₹5000.


Answer

Customer
Create Customer Table
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Phone VARCHAR(15),
    City VARCHAR(30)
);


Product

Create Product Table
CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    Price DECIMAL(10,2)
);

Orders

Create Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

Insert Sample Data

Customer

INSERT INTO Customer VALUES
(1,'Rahul','rahul@gmail.com','9876543210','Rajkot'),
(2,'Priya','priya@gmail.com','9876543211','Ahmedabad'),
(3,'Amit','amit@gmail.com','9876543212','Surat');

Product

INSERT INTO Product VALUES
(101,'Laptop','Electronics',50000),
(102,'Mouse','Electronics',500),
(103,'Keyboard','Electronics',1200),
(104,'Printer','Electronics',8000);

Orders

INSERT INTO Orders VALUES
(1,1,101,1,'2025-01-10',50000),
(2,1,102,2,'2025-01-10',1000),
(3,2,104,1,'2025-01-15',8000),
(4,3,103,2,'2025-01-20',2400);

SQL Queries

1. Display list of all customers
SELECT * FROM Customer;

2. Display list of all available product names
SELECT ProductName FROM Product;

3. Display total products purchased by each customer
SELECT Customer.Name, SUM(Orders.Quantity) AS TotalProducts
FROM Orders
JOIN Customer ON Orders.CustomerID = Customer.CustomerID
GROUP BY Customer.Name;

4. Display quantity of each product purchased by a particular customer
SELECT Customer.Name, Product.ProductName, Orders.Quantity
FROM Orders
JOIN Customer ON Orders.CustomerID = Customer.CustomerID
JOIN Product ON Orders.ProductID = Product.ProductID
WHERE Customer.Name = 'Rahul';

5. Display customer invoice
SELECT Customer.Name,
Product.ProductName,
Product.Price,
Orders.Quantity,
Orders.TotalAmount,
Orders.OrderDate
FROM Orders
JOIN Customer ON Orders.CustomerID = Customer.CustomerID
JOIN Product ON Orders.ProductID = Product.ProductID;

6. Display customers who purchased products worth more than ₹5000
SELECT Customer.Name, Orders.TotalAmount
FROM Orders
JOIN Customer ON Orders.CustomerID = Customer.CustomerID
WHERE Orders.TotalAmount > 5000;