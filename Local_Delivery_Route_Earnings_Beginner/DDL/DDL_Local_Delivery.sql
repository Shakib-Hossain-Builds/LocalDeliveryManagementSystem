/*
============================================================
PROJECT : LOCAL DELIVERY ROUTE & EARNINGS SYSTEM
FILE    : DDL_Local_Delivery.sql
============================================================

CONTENTS IN ORDER: DDL
    => PART01: CREATE A DATABASE
    => PART02: CREATE TABLES WITH COLUMN DEFINITION RELATED TO THE PROJECT
    => PART03: ALTER, DROP AND MODIFY TABLES & COLUMNS
    => PART04: CREATE CLUSTERED & NONCLUSTERED INDEX
    => PART05: CREATE SEQUENCE & ALTER SEQUENCE
    => PART06: CREATE FUNCTION (SCALAR, SIMPLE TABLE VALUED, MULTI-STATEMENT)
    => PART07: CREATE STORED PROCEDURE & ALTER STORED PROCEDURE
    => PART08: CREATE TRIGGER (FOR/AFTER TRIGGER)
    => PART09: CREATE A VIEW & ALTER VIEW
============================================================
*/

/*============================================================
  PART 01: CREATE A DATABASE
============================================================*/

-- If the database already exists, delete it first.
IF DB_ID('LocalDeliveryBeginnerDB') IS NOT NULL
BEGIN
    ALTER DATABASE LocalDeliveryBeginnerDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE LocalDeliveryBeginnerDB;
END
GO

-- Create our project database
CREATE DATABASE LocalDeliveryBeginnerDB;
GO

-- Select the database
USE LocalDeliveryBeginnerDB;
GO


/*============================================================
  PART 02: CREATE TABLES WITH COLUMN DEFINITIONS
============================================================*/

-- TABLE 01: Customers
-- Stores people/businesses who request deliveries.
CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Address VARCHAR(200) NOT NULL,
    Area VARCHAR(50) NOT NULL,
    IsActive BIT DEFAULT 1
);
GO

-- TABLE 02: Drivers
-- Stores delivery drivers.
CREATE TABLE Drivers
(
    DriverID INT IDENTITY(1,1) PRIMARY KEY,
    DriverName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    LicenseNo VARCHAR(50) UNIQUE,
    Salary DECIMAL(10,2) DEFAULT 0,
    DriverStatus VARCHAR(20) DEFAULT 'Active'
        CHECK (DriverStatus IN ('Active','Inactive'))
);
GO

-- TABLE 03: Vehicles
CREATE TABLE Vehicles
(
    VehicleID INT IDENTITY(1,1) PRIMARY KEY,
    VehicleNo VARCHAR(30) NOT NULL UNIQUE,
    VehicleType VARCHAR(30) NOT NULL,
    VehicleStatus VARCHAR(20) DEFAULT 'Available'
        CHECK (VehicleStatus IN ('Available','Assigned','Repair'))
);
GO

-- TABLE 04: Routes
CREATE TABLE Routes
(
    RouteID INT IDENTITY(1,1) PRIMARY KEY,
    RouteName VARCHAR(100) NOT NULL,
    StartPoint VARCHAR(100) NOT NULL,
    EndPoint VARCHAR(100) NOT NULL,
    DistanceKM DECIMAL(6,2) NOT NULL
        CHECK (DistanceKM > 0)
);
GO

-- TABLE 05: Orders
-- One customer can have many orders.
CREATE TABLE Orders
(
    OrderID INT IDENTITY(1001,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    OrderAmount DECIMAL(10,2) NOT NULL
        CHECK (OrderAmount >= 0),
    PaymentMethod VARCHAR(20) DEFAULT 'Cash',
    OrderStatus VARCHAR(20) DEFAULT 'Pending',

    -- Foreign key connects Orders to Customers
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

-- TABLE 06: Deliveries
-- Connects an order with driver, vehicle and route.
CREATE TABLE Deliveries
(
    DeliveryID INT IDENTITY(5001,1) PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    DriverID INT NOT NULL,
    VehicleID INT NOT NULL,
    RouteID INT NOT NULL,
    DeliveryDate DATE DEFAULT GETDATE(),
    DeliveryFee DECIMAL(10,2) NOT NULL
        CHECK (DeliveryFee >= 0),
    DeliveryStatus VARCHAR(20) DEFAULT 'Assigned',

    CONSTRAINT FK_Deliveries_Orders
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CONSTRAINT FK_Deliveries_Drivers
        FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID),
    CONSTRAINT FK_Deliveries_Vehicles
        FOREIGN KEY (VehicleID) REFERENCES Vehicles(VehicleID),
    CONSTRAINT FK_Deliveries_Routes
        FOREIGN KEY (RouteID) REFERENCES Routes(RouteID)
);
GO

-- TABLE 07: Expenses
CREATE TABLE Expenses
(
    ExpenseID INT IDENTITY(1,1) PRIMARY KEY,
    DriverID INT NULL,
    VehicleID INT NULL,
    ExpenseDate DATE DEFAULT GETDATE(),
    ExpenseType VARCHAR(30) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    Description VARCHAR(200),

    CONSTRAINT FK_Expenses_Drivers
        FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID),
    CONSTRAINT FK_Expenses_Vehicles
        FOREIGN KEY (VehicleID) REFERENCES Vehicles(VehicleID)
);
GO

-- TABLE 08: DriverEarnings
CREATE TABLE DriverEarnings
(
    EarningID INT IDENTITY(1,1) PRIMARY KEY,
    DriverID INT NOT NULL,
    DeliveryID INT NOT NULL UNIQUE,
    EarningDate DATE DEFAULT GETDATE(),
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount >= 0),

    CONSTRAINT FK_DriverEarnings_Drivers
        FOREIGN KEY (DriverID) REFERENCES Drivers(DriverID),
    CONSTRAINT FK_DriverEarnings_Deliveries
        FOREIGN KEY (DeliveryID) REFERENCES Deliveries(DeliveryID)
);
GO


/*============================================================
  PART 03: ALTER, DROP AND MODIFY TABLES & COLUMNS
============================================================*/

-- ADD a new column to Customers
ALTER TABLE Customers
ADD Email VARCHAR(100) NULL;
GO

-- ADD a default constraint to the new column
ALTER TABLE Customers
ADD CONSTRAINT DF_Customers_Email DEFAULT 'Not Provided' FOR Email;
GO

-- Add a column to Routes for route type
ALTER TABLE Routes
ADD RouteType VARCHAR(20) NULL;
GO

-- Update existing rows before making RouteType NOT NULL
UPDATE Routes
SET RouteType = 'Local'
WHERE RouteType IS NULL;
GO

-- MODIFY the column using ALTER COLUMN
ALTER TABLE Routes
ALTER COLUMN RouteType VARCHAR(20) NOT NULL;
GO

-- Example of adding another temporary column
ALTER TABLE Customers
ADD TemporaryColumn VARCHAR(20) NULL;
GO

-- DROP the temporary column
ALTER TABLE Customers
DROP COLUMN TemporaryColumn;
GO

-- IMPORTANT: DROP TABLE is dangerous because it removes the table.
-- We demonstrate DROP TABLE only on a temporary practice table.
CREATE TABLE PracticeDropTable
(
    ID INT
);
GO

DROP TABLE PracticeDropTable;
GO


/*============================================================
  PART 04: CREATE CLUSTERED & NONCLUSTERED INDEX
============================================================*/

-- A PRIMARY KEY normally creates a clustered index by default
-- when no other clustered index exists.

-- Create a NONCLUSTERED index on Customer Area.
CREATE NONCLUSTERED INDEX IX_Customers_Area
ON Customers(Area);
GO

-- Another NONCLUSTERED index for order date.
CREATE NONCLUSTERED INDEX IX_Orders_OrderDate
ON Orders(OrderDate);
GO

-- To explicitly understand a clustered index, create one on a
-- table without a primary key.
CREATE TABLE IndexPractice
(
    ID INT NOT NULL,
    Name VARCHAR(50)
);
GO

CREATE CLUSTERED INDEX IX_IndexPractice_ID
ON IndexPractice(ID);
GO

-- Clean up the practice table after learning.
DROP TABLE IndexPractice;
GO


/*============================================================
  PART 05: CREATE SEQUENCE & ALTER SEQUENCE
============================================================*/

-- A SEQUENCE generates numbers independently from a table.
CREATE SEQUENCE DeliveryReferenceSequence
    AS INT
    START WITH 10000
    INCREMENT BY 1;
GO

-- Change the sequence so the next value is at least 20000.
ALTER SEQUENCE DeliveryReferenceSequence
    RESTART WITH 20000;
GO


/*============================================================
  PART 06: CREATE FUNCTIONS
============================================================*/

/*----------------------
  6.1 SCALAR FUNCTION
  Returns ONE value.
----------------------*/
CREATE FUNCTION fn_CalculateDriverEarning
(
    @DeliveryFee DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    -- Driver receives 70% of delivery fee.
    RETURN @DeliveryFee * 0.70;
END;
GO

/*----------------------
  6.2 SIMPLE TABLE-VALUED FUNCTION
  Returns a TABLE.
----------------------*/
CREATE FUNCTION fn_GetDriverDeliveries
(
    @DriverID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        DeliveryID,
        OrderID,
        DriverID,
        DeliveryDate,
        DeliveryFee,
        DeliveryStatus
    FROM Deliveries
    WHERE DriverID = @DriverID
);
GO

/*----------------------
  6.3 MULTI-STATEMENT TABLE-VALUED FUNCTION
  Creates a table variable and returns it.
----------------------*/
CREATE FUNCTION fn_GetDriverSummary
(
    @DriverID INT
)
RETURNS @Summary TABLE
(
    DriverID INT,
    TotalDeliveries INT,
    TotalFees DECIMAL(12,2)
)
AS
BEGIN
    INSERT INTO @Summary
    SELECT
        @DriverID,
        COUNT(*),
        ISNULL(SUM(DeliveryFee), 0)
    FROM Deliveries
    WHERE DriverID = @DriverID;

    RETURN;
END;
GO


/*============================================================
  PART 07: CREATE STORED PROCEDURE & ALTER STORED PROCEDURE
============================================================*/

/*----------------------
  7.1 CREATE PROCEDURE
  Inserts a customer.
----------------------*/
CREATE PROCEDURE sp_AddCustomer
    @CustomerName VARCHAR(100),
    @Phone VARCHAR(20),
    @Address VARCHAR(200),
    @Area VARCHAR(50),
    @Email VARCHAR(100) = NULL
AS
BEGIN
    INSERT INTO Customers
        (CustomerName, Phone, Address, Area, Email)
    VALUES
        (@CustomerName, @Phone, @Address, @Area, @Email);
END;
GO

/*----------------------
  7.2 PROCEDURE WITH OUTPUT PARAMETER
----------------------*/
CREATE PROCEDURE sp_AddCustomerWithOutput
    @CustomerName VARCHAR(100),
    @Phone VARCHAR(20),
    @Address VARCHAR(200),
    @Area VARCHAR(50),
    @NewCustomerID INT OUTPUT
AS
BEGIN
    INSERT INTO Customers(CustomerName, Phone, Address, Area)
    VALUES(@CustomerName, @Phone, @Address, @Area);

    SET @NewCustomerID = SCOPE_IDENTITY();
END;
GO

/*----------------------
  7.3 UPDATE PROCEDURE
----------------------*/
CREATE PROCEDURE sp_UpdateCustomer
    @CustomerID INT,
    @CustomerName VARCHAR(100),
    @Phone VARCHAR(20),
    @Area VARCHAR(50)
AS
BEGIN
    UPDATE Customers
    SET CustomerName = @CustomerName,
        Phone = @Phone,
        Area = @Area
    WHERE CustomerID = @CustomerID;
END;
GO

/*----------------------
  7.4 DELETE PROCEDURE
----------------------*/
CREATE PROCEDURE sp_DeleteCustomer
    @CustomerID INT
AS
BEGIN
    DELETE FROM Customers
    WHERE CustomerID = @CustomerID;
END;
GO

/*----------------------
  7.5 PROCEDURE WITH TRY/CATCH + RAISERROR
----------------------*/
CREATE PROCEDURE sp_AddExpense
    @DriverID INT,
    @VehicleID INT,
    @ExpenseType VARCHAR(30),
    @Amount DECIMAL(10,2),
    @Description VARCHAR(200)
AS
BEGIN
    BEGIN TRY
        IF @Amount <= 0
        BEGIN
            RAISERROR('Expense amount must be greater than zero.', 16, 1);
            RETURN;
        END;

        INSERT INTO Expenses
            (DriverID, VehicleID, ExpenseType, Amount, Description)
        VALUES
            (@DriverID, @VehicleID, @ExpenseType, @Amount, @Description);
    END TRY
    BEGIN CATCH
        PRINT 'An error occurred.';
        PRINT ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO

-- ALTER a stored procedure.
-- Here we add Email to the normal customer procedure.
ALTER PROCEDURE sp_AddCustomer
    @CustomerName VARCHAR(100),
    @Phone VARCHAR(20),
    @Address VARCHAR(200),
    @Area VARCHAR(50),
    @Email VARCHAR(100) = NULL
AS
BEGIN
    INSERT INTO Customers
        (CustomerName, Phone, Address, Area, Email)
    VALUES
        (@CustomerName, @Phone, @Address, @Area, @Email);

    PRINT 'Customer inserted successfully.';
END;
GO


/*============================================================
  PART 08: CREATE TRIGGER (FOR/AFTER TRIGGER)
============================================================*/

-- Audit table for learning triggers.
CREATE TABLE DeliveryAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    DeliveryID INT,
    ActionName VARCHAR(30),
    ActionDate DATETIME DEFAULT GETDATE()
);
GO

-- AFTER INSERT trigger.
-- SQL Server treats FOR and AFTER as equivalent here.
CREATE TRIGGER trg_Delivery_AfterInsert
ON Deliveries
AFTER INSERT
AS
BEGIN
    INSERT INTO DeliveryAudit(DeliveryID, ActionName)
    SELECT DeliveryID, 'INSERT'
    FROM inserted;
END;
GO

-- AFTER UPDATE trigger.
CREATE TRIGGER trg_Delivery_AfterUpdate
ON Deliveries
AFTER UPDATE
AS
BEGIN
    INSERT INTO DeliveryAudit(DeliveryID, ActionName)
    SELECT DeliveryID, 'UPDATE'
    FROM inserted;
END;
GO

/*
NOTE:
INSTEAD OF triggers will be demonstrated on a VIEW in Part 09,
because that is a useful beginner example.
*/


/*============================================================
  PART 09: CREATE A VIEW & ALTER VIEW
============================================================*/

-- Simple view: customer information.
CREATE VIEW vw_CustomerList
AS
SELECT
    CustomerID,
    CustomerName,
    Phone,
    Address,
    Area,
    Email,
    IsActive
FROM Customers;
GO

-- ALTER VIEW changes the existing view.
ALTER VIEW vw_CustomerList
AS
SELECT
    CustomerID,
    CustomerName,
    Phone,
    Address,
    Area,
    Email,
    IsActive
FROM Customers
WHERE IsActive = 1;
GO

-- A view that joins several project tables.
CREATE VIEW vw_DeliveryReport
AS
SELECT
    D.DeliveryID,
    O.OrderID,
    C.CustomerName,
    DR.DriverName,
    V.VehicleNo,
    R.RouteName,
    D.DeliveryDate,
    D.DeliveryFee,
    D.DeliveryStatus
FROM Deliveries AS D
INNER JOIN Orders AS O
    ON D.OrderID = O.OrderID
INNER JOIN Customers AS C
    ON O.CustomerID = C.CustomerID
INNER JOIN Drivers AS DR
    ON D.DriverID = DR.DriverID
INNER JOIN Vehicles AS V
    ON D.VehicleID = V.VehicleID
INNER JOIN Routes AS R
    ON D.RouteID = R.RouteID;
GO

-- Simple view specifically for demonstrating an INSTEAD OF trigger.
CREATE VIEW vw_SimpleCustomers
AS
SELECT CustomerID, CustomerName, Phone, Address, Area
FROM Customers;
GO

-- INSTEAD OF INSERT trigger on the view.
CREATE TRIGGER trg_SimpleCustomers_InsteadOfInsert
ON vw_SimpleCustomers
INSTEAD OF INSERT
AS
BEGIN
    INSERT INTO Customers(CustomerName, Phone, Address, Area)
    SELECT CustomerName, Phone, Address, Area
    FROM inserted;
END;
GO

/*============================================================
  END OF DDL
============================================================

After executing this file, your database structure is ready.
Next run DML_Local_Delivery.sql.
============================================================
*/
