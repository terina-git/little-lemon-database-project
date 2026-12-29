-- Little Lemon Database Project

CREATE DATABASE IF NOT EXISTS LittleLemonDB;

USE LittleLemonDB;

-- Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

-- Bookings table
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    BookingDate DATE NOT NULL,
    TableNo INT NOT NULL,
    NumberOfGuests INT NOT NULL,
    CustomerID INT,
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

-- Employees table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Role VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Menu items table
CREATE TABLE MenuItems (
    MenuItemID INT PRIMARY KEY AUTO_INCREMENT,
    ItemName VARCHAR(100),
    Price DECIMAL(10,2),
    Category VARCHAR(50)
);

-- Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    Quantity INT,
    TotalCost DECIMAL(10,2),
    CustomerID INT,
    MenuItemID INT,
    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),
    FOREIGN KEY (MenuItemID)
        REFERENCES MenuItems(MenuItemID)
);
