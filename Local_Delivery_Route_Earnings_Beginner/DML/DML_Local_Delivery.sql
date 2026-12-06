/*
============================================================
PROJECT : LOCAL DELIVERY ROUTE & EARNINGS SYSTEM
FILE    : DML_Local_Delivery.sql
============================================================

Table of Contents: DML
    => SECTION 01: INSERT DATA USING INSERT INTO KEYWORD
    => SECTION 02: SHOW ALL DATA FROM TABLE
       2.1 : INSERT DATA THROUGH STORED PROCEDURE WITH OUTPUT PARAMETER
       2.2 : INSERT DATA USING SEQUENCE VALUE
    => SECTION 03: UPDATE DELETE DATA THROUGH STORED PROCEDURE
       3.1 : UPDATE DATA THROUGH STORED PROCEDURE
       3.2 : DELETE DATA THROUGH STORED PROCEDURE
       3.3 : STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR
    => SECTION 04: INSERT UPDATE DELETE DATA THROUGH VIEW
       4.1 : INSERT DATA THROUGH VIEW
       4.2 : UPDATE DATA THROUGH VIEW
       4.3 : DELETE DATA THROUGH VIEW
    => SECTION 05: RETRIEVE DATA USING FUNCTIONS
    => SECTION 06: TEST TRIGGERS
    => SECTION 07: QUERY
       7.01 : SELECT FROM TABLE
       7.02 : SELECT FROM VIEW
       7.03 : SELECT INTO
       7.04 : IMPLICIT JOIN WITH WHERE, ORDER BY
       7.05 : INNER JOIN WITH GROUP BY
       7.06 : OUTER JOIN
       7.07 : CROSS JOIN
       7.08 : TOP WITH TIES
       7.09 : DISTINCT
       7.10 : COMPARISON, LOGICAL AND BETWEEN
       7.11 : LIKE, IN, NOT IN, AND IS NULL
       7.12 : OFFSET FETCH
       7.13 : UNION
       7.14 : EXCEPT INTERSECT
       7.15 : AGGREGATE FUNCTIONS
       7.16 : GROUP BY & HAVING
       7.17 : ROLLUP & CUBE
       7.18 : GROUPING SETS
       7.19 : SUBQUERIES
       7.20 : EXISTS
       7.21 : CTE
       7.22 : MERGE
       7.23 : BUILT-IN FUNCTIONS
       7.24 : CASE
       7.25 : IIF
       7.26 : COALESCE & ISNULL
       7.27 : WHILE
       7.28 : GROUPING FUNCTION
       7.29 : RANKING FUNCTION
       7.30 : IF ELSE & PRINT
       7.31 : TRY CATCH
       7.32 : GOTO
       7.33 : WAITFOR
       7.34 : sp_helptext
       7.35 : TRANSACTION WITH SAVEPOINT
    => SECTION 08: INSERT DATA THROUGH STORED PROCEDURE
    => SECTION 09: CHECK TABLE STRUCTURE, CONSTRAINTS, INDEXES,
                  FUNCTIONS AND PROCEDURES

Run from TOP to BOTTOM.
============================================================
*/

USE LocalDeliveryBeginnerDB;
GO

/*============================================================
  SECTION 01: INSERT DATA USING INSERT INTO
============================================================*/

-- Customers
INSERT INTO Customers(CustomerName, Phone, Address, Area, Email)
VALUES
('Rahim', '01710000001', 'Mirpur 10', 'Mirpur', 'rahim@gmail.com'),
('Karim', '01710000002', 'Dhanmondi 27', 'Dhanmondi', 'karim@gmail.com'),
('Jamal', '01710000003', 'Uttara Sector 7', 'Uttara', 'jamal@gmail.com'),
('Hasan', '01710000004', 'Mohammadpur', 'Mohammadpur', 'hasan@gmail.com'),
('Rina',  '01710000005', 'Banani', 'Banani', 'rina@gmail.com'),
('Bina',  '01710000006', 'Farmgate', 'Farmgate', NULL),
('Nadia', '01710000007', 'Gulshan 1', 'Gulshan', 'nadia@gmail.com'),
('Sakib', '01710000008', 'Khilgaon', 'Khilgaon', 'sakib@gmail.com');
GO

-- Drivers
INSERT INTO Drivers(DriverName, Phone, LicenseNo, Salary)
VALUES
('Rashed', '01810000001', 'DL-1001', 15000),
('Sohel',  '01810000002', 'DL-1002', 16000),
('Babul',  '01810000003', 'DL-1003', 15500),
('Nayeem', '01810000004', 'DL-1004', 17000),
('Imran',  '01810000005', 'DL-1005', 15000);
GO

SELECT* FROM Drivers

-- Vehicles
INSERT INTO Vehicles(VehicleNo, VehicleType)
VALUES
('DHAKA-M-101', 'Motorcycle'),
('DHAKA-M-102', 'Motorcycle'),
('DHAKA-V-201', 'Van'),
('DHAKA-V-202', 'Van'),
('DHAKA-B-301', 'Bicycle');
GO

-- Routes
INSERT INTO Routes(RouteName, StartPoint, EndPoint, DistanceKM, RouteType)
VALUES
('Mirpur-Dhanmondi', 'Mirpur', 'Dhanmondi', 8.50, 'Local'),
('Uttara-Gulshan', 'Uttara', 'Gulshan', 12.00, 'Local'),
('Banani-Motijheel', 'Banani', 'Motijheel', 11.50, 'Local'),
('Mohammadpur-Farmgate', 'Mohammadpur', 'Farmgate', 6.00, 'Local'),
('Khilgaon-Gulshan', 'Khilgaon', 'Gulshan', 9.00, 'Local');
GO
SELECT* FROM Routes
-- Orders
INSERT INTO Orders(CustomerID, OrderDate, OrderAmount, PaymentMethod, OrderStatus)
VALUES
(1, '2026-10-01 09:00', 500, 'Cash', 'Delivered'),
(2, '2026-10-01 10:00', 800, 'bKash', 'Delivered'),
(3, '2026-10-02 11:00', 650, 'Nagad', 'Delivered'),
(4, '2026-10-02 12:00', 400, 'Cash', 'Delivered'),
(5, '2026-10-03 09:30', 1000, 'Card', 'Delivered'),
(6, '2026-10-03 14:00', 350, 'Cash', 'Delivered'),
(7, '2026-10-04 15:00', 700, 'bKash', 'Delivered'),
(8, '2026-10-04 16:00', 450, 'Nagad', 'Delivered'),
(1, '2026-10-05 09:00', 900, 'Cash', 'Delivered'),
(2, '2026-10-05 10:30', 550, 'bKash', 'Delivered'),
(3, '2026-10-06 11:00', 750, 'Cash', 'Pending'),
(4, '2026-10-06 12:00', 300, 'Cash', 'Pending');
GO

-- Deliveries
INSERT INTO Deliveries(OrderID, DriverID, VehicleID, RouteID, DeliveryDate, DeliveryFee, DeliveryStatus)
VALUES
(1001, 1, 1, 1, '2026-10-01', 80, 'Delivered'),
(1002, 2, 2, 2, '2026-10-01', 100, 'Delivered'),
(1003, 3, 3, 3, '2026-10-02', 120, 'Delivered'),
(1004, 4, 4, 4, '2026-10-02', 70, 'Delivered'),
(1005, 5, 5, 5, '2026-10-03', 90, 'Delivered'),
(1006, 1, 1, 1, '2026-10-03', 80, 'Delivered'),
(1007, 2, 2, 2, '2026-10-04', 100, 'Delivered'),
(1008, 3, 3, 3, '2026-10-04', 120, 'Delivered'),
(1009, 4, 4, 4, '2026-10-05', 70, 'Delivered'),
(1010, 5, 5, 5, '2026-10-05', 90, 'Delivered'),
(1011, 1, 1, 1, '2026-10-06', 80, 'Assigned'),
(1012, 2, 2, 2, '2026-10-06', 100, 'Assigned');
GO

-- Expenses
INSERT INTO Expenses(DriverID, VehicleID, ExpenseDate, ExpenseType, Amount, Description)
VALUES
(1, 1, '2026-10-01', 'Fuel', 300, 'Fuel for delivery'),
(2, 2, '2026-10-01', 'Fuel', 280, 'Fuel for delivery'),
(3, 3, '2026-10-02', 'Repair', 500, 'Brake repair'),
(4, 4, '2026-10-02', 'Fuel', 350, 'Fuel'),
(5, 5, '2026-10-03', 'Maintenance', 200, 'Basic maintenance'),
(1, 1, '2026-10-04', 'Parking', 100, 'Parking fee'),
(2, 2, '2026-10-05', 'Toll', 150, 'Road toll');
GO

-- Driver earnings: 70% of delivery fee.
INSERT INTO DriverEarnings(DriverID, DeliveryID, EarningDate, Amount)
SELECT DriverID,
       DeliveryID,
       DeliveryDate,
       DeliveryFee * 0.70
FROM Deliveries;
GO


/*============================================================
  SECTION 02: SHOW ALL DATA FROM TABLE
============================================================*/

SELECT * FROM Customers;
SELECT * FROM Drivers;
SELECT * FROM Vehicles;
SELECT * FROM Routes;
SELECT * FROM Orders;
SELECT * FROM Deliveries;
SELECT * FROM Expenses;
SELECT * FROM DriverEarnings;
GO

/*------------------------------------------------------------
  2.1 INSERT DATA THROUGH STORED PROCEDURE WITH OUTPUT PARAMETER
------------------------------------------------------------*/
DECLARE @NewCustomerID INT;

EXEC sp_AddCustomerWithOutput
    @CustomerName = 'New Customer',
    @Phone = '01719999999',
    @Address = 'Dhaka',
    @Area = 'Mirpur',
    @NewCustomerID = @NewCustomerID OUTPUT;

PRINT 'New Customer ID = ' + CAST(@NewCustomerID AS VARCHAR(10));
GO

/*------------------------------------------------------------
  2.2 INSERT DATA USING SEQUENCE VALUE
------------------------------------------------------------*/
-- NEXT VALUE FOR gets the next number from our sequence.
SELECT NEXT VALUE FOR DeliveryReferenceSequence AS DeliveryReference;
SELECT NEXT VALUE FOR DeliveryReferenceSequence AS DeliveryReference;
GO


/*============================================================
  SECTION 03: UPDATE DELETE DATA THROUGH STORED PROCEDURE
============================================================*/

/* 3.1 UPDATE DATA THROUGH STORED PROCEDURE */
EXEC sp_UpdateCustomer
    @CustomerID = 1,
    @CustomerName = 'Rahim Updated',
    @Phone = '01710000001',
    @Area = 'Mirpur 10';
GO

SELECT * FROM Customers WHERE CustomerID = 1;
GO

/* 3.2 DELETE DATA THROUGH STORED PROCEDURE */
-- We inserted CustomerID later through procedure, so delete that test row.
-- Find it first.
SELECT * FROM Customers WHERE CustomerName = 'New Customer';
GO

-- The ID may be 9 depending on the inserted data.
-- This demonstrates the DELETE procedure.
-- EXEC sp_DeleteCustomer @CustomerID = 9;
GO

/* 3.3 STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR */
-- This should produce an error because amount is negative.
-- Uncomment to test.
-- EXEC sp_AddExpense 1, 1, 'Fuel', -100, 'Testing error';
GO


/*============================================================
  SECTION 04: INSERT UPDATE DELETE DATA THROUGH VIEW
============================================================*/

/* 4.1 INSERT DATA THROUGH VIEW */
-- Our INSTEAD OF trigger makes this possible.
INSERT INTO vw_SimpleCustomers(CustomerName, Phone, Address, Area)
VALUES('View Customer', '01718888888', 'Dhaka', 'Uttara');
GO

/* 4.2 UPDATE DATA THROUGH VIEW */
-- A simple single-table view can normally be updated directly.
UPDATE vw_SimpleCustomers
SET Area = 'Gulshan'
WHERE CustomerName = 'View Customer';
GO

/* 4.3 DELETE DATA THROUGH VIEW */
DELETE FROM vw_SimpleCustomers
WHERE CustomerName = 'View Customer';
GO


/*============================================================
  SECTION 05: RETRIEVE DATA USING FUNCTIONS
============================================================*/

-- 5.1 SCALAR FUNCTION
SELECT
    DeliveryID,
    DeliveryFee,
    dbo.fn_CalculateDriverEarning(DeliveryFee) AS DriverEarning
FROM Deliveries;
GO

-- 5.2 SIMPLE TABLE-VALUED FUNCTION
SELECT *
FROM dbo.fn_GetDriverDeliveries(1);
GO

-- 5.3 MULTI-STATEMENT TABLE-VALUED FUNCTION
SELECT *
FROM dbo.fn_GetDriverSummary(1);
GO


/*============================================================
  SECTION 06: TEST TRIGGER
============================================================*/

-- Insert a delivery to test AFTER INSERT trigger.
-- Use a new order first.
INSERT INTO Orders(CustomerID, OrderAmount, PaymentMethod, OrderStatus)
VALUES(1, 600, 'Cash', 'Assigned');
GO

DECLARE @NewOrderID INT = SCOPE_IDENTITY();
-- SCOPE_IDENTITY is not available across GO batches,
-- so for a beginner test, get the newest OrderID manually.
SELECT TOP 1 OrderID FROM Orders ORDER BY OrderID DESC;
GO

-- Test AFTER UPDATE trigger using an existing delivery.
UPDATE Deliveries
SET DeliveryStatus = 'Delivered'
WHERE DeliveryID = 5001;
GO

-- See trigger results.
SELECT * FROM DeliveryAudit;
GO


/*============================================================
  SECTION 07: QUERY
============================================================*/

/*------------------------------------------------------------
  7.01 SELECT FROM TABLE
------------------------------------------------------------*/
SELECT CustomerID, CustomerName, Area
FROM Customers;
GO

/*------------------------------------------------------------
  7.02 SELECT FROM VIEW
------------------------------------------------------------*/
SELECT * FROM vw_CustomerList;
SELECT * FROM vw_DeliveryReport;
GO

/*------------------------------------------------------------
  7.03 SELECT INTO
------------------------------------------------------------*/
-- SELECT INTO creates a NEW table using query results.
IF OBJECT_ID('CustomerBackup', 'U') IS NOT NULL
    DROP TABLE CustomerBackup;

SELECT CustomerID, CustomerName, Phone, Area
INTO CustomerBackup
FROM Customers;

SELECT * FROM CustomerBackup;
GO

/*------------------------------------------------------------
  7.04 IMPLICIT JOIN WITH WHERE + ORDER BY
------------------------------------------------------------*/
SELECT
    C.CustomerName,
    O.OrderID,
    O.OrderAmount
FROM Customers AS C, Orders AS O
WHERE C.CustomerID = O.CustomerID
ORDER BY O.OrderAmount DESC;
GO

/*------------------------------------------------------------
  7.05 INNER JOIN WITH GROUP BY
------------------------------------------------------------*/
SELECT
    DR.DriverName,
    COUNT(D.DeliveryID) AS TotalDeliveries,
    SUM(D.DeliveryFee) AS TotalFees
FROM Drivers AS DR
INNER JOIN Deliveries AS D
    ON DR.DriverID = D.DriverID
GROUP BY DR.DriverName;
GO

/*------------------------------------------------------------
  7.06 OUTER JOIN
------------------------------------------------------------*/
-- LEFT JOIN shows all drivers even if they have no delivery.
SELECT
    DR.DriverName,
    D.DeliveryID,
    D.DeliveryFee
FROM Drivers AS DR
LEFT JOIN Deliveries AS D
    ON DR.DriverID = D.DriverID;
GO

-- RIGHT JOIN example
SELECT
    DR.DriverName,
    D.DeliveryID
FROM Drivers AS DR
RIGHT JOIN Deliveries AS D
    ON DR.DriverID = D.DriverID;
GO

-- FULL OUTER JOIN example
SELECT
    DR.DriverName,
    D.DeliveryID
FROM Drivers AS DR
FULL OUTER JOIN Deliveries AS D
    ON DR.DriverID = D.DriverID;
GO

/*------------------------------------------------------------
  7.07 CROSS JOIN
------------------------------------------------------------*/
-- Every driver is combined with every vehicle.
SELECT
    DR.DriverName,
    V.VehicleNo
FROM Drivers AS DR
CROSS JOIN Vehicles AS V;
GO

/*------------------------------------------------------------
  7.08 TOP CLAUSE WITH TIES
------------------------------------------------------------*/
SELECT TOP 3 WITH TIES
    DeliveryID,
    DeliveryFee
FROM Deliveries
ORDER BY DeliveryFee DESC;
GO

/*------------------------------------------------------------
  7.09 DISTINCT
------------------------------------------------------------*/
SELECT DISTINCT Area
FROM Customers;
GO

/*------------------------------------------------------------
  7.10 COMPARISON, LOGICAL AND BETWEEN
------------------------------------------------------------*/
SELECT * FROM Deliveries WHERE DeliveryFee > 80;
SELECT * FROM Deliveries WHERE DeliveryFee >= 80 AND DeliveryFee <= 120;
SELECT * FROM Deliveries WHERE DeliveryFee BETWEEN 80 AND 120;
SELECT * FROM Deliveries WHERE DeliveryStatus = 'Delivered' OR DeliveryStatus = 'Assigned';
SELECT * FROM Deliveries WHERE NOT DeliveryStatus = 'Cancelled';
GO

/*------------------------------------------------------------
  7.11 LIKE, IN, NOT IN, AND IS NULL
------------------------------------------------------------*/
SELECT * FROM Customers WHERE CustomerName LIKE 'R%';
SELECT * FROM Customers WHERE Area IN ('Mirpur', 'Uttara', 'Gulshan');
SELECT * FROM Customers WHERE Area NOT IN ('Mirpur', 'Uttara');
SELECT * FROM Customers WHERE Email IS NULL;
SELECT * FROM Customers WHERE Email IS NOT NULL;
GO

/*------------------------------------------------------------
  7.12 OFFSET FETCH
------------------------------------------------------------*/
SELECT CustomerID, CustomerName
FROM Customers
ORDER BY CustomerID
OFFSET 2 ROWS
FETCH NEXT 3 ROWS ONLY;
GO

/*------------------------------------------------------------
  7.13 UNION
------------------------------------------------------------*/
SELECT Area FROM Customers WHERE Area IN ('Mirpur', 'Uttara')
UNION
SELECT Area FROM Customers WHERE Area IN ('Gulshan', 'Banani');
GO

/*------------------------------------------------------------
  7.14 EXCEPT INTERSECT
------------------------------------------------------------*/
-- EXCEPT: areas in first query but not second.
SELECT Area FROM Customers
EXCEPT
SELECT RouteName FROM Routes;
GO



-- INTERSECT: values existing in both queries.
SELECT Area FROM Customers
INTERSECT
SELECT Area FROM Customers WHERE IsActive = 1;
GO

/*------------------------------------------------------------
  7.15 AGGREGATE FUNCTIONS
------------------------------------------------------------*/
SELECT
    COUNT(*) AS TotalDeliveries,
    SUM(DeliveryFee) AS TotalFees,
    AVG(DeliveryFee) AS AverageFee,
    MIN(DeliveryFee) AS MinimumFee,
    MAX(DeliveryFee) AS MaximumFee
FROM Deliveries;
GO

/*------------------------------------------------------------
  7.16 GROUP BY & HAVING
------------------------------------------------------------*/
SELECT
    DriverID,
    COUNT(*) AS TotalDeliveries,
    SUM(DeliveryFee) AS TotalFees
FROM Deliveries
GROUP BY DriverID
HAVING SUM(DeliveryFee) > 150;
GO

/*------------------------------------------------------------
  7.17 ROLLUP & CUBE
------------------------------------------------------------*/
-- ROLLUP gives subtotals and grand total.
SELECT
    DriverID,
    DeliveryStatus,
    SUM(DeliveryFee) AS TotalFee
FROM Deliveries
GROUP BY ROLLUP(DriverID, DeliveryStatus);
GO

-- CUBE creates totals for combinations of the grouping columns.
SELECT
    DriverID,
    DeliveryStatus,
    SUM(DeliveryFee) AS TotalFee
FROM Deliveries
GROUP BY CUBE(DriverID, DeliveryStatus);
GO

/*------------------------------------------------------------
  7.18 GROUPING SETS
------------------------------------------------------------*/
SELECT
    DriverID,
    DeliveryStatus,
    SUM(DeliveryFee) AS TotalFee
FROM Deliveries
GROUP BY GROUPING SETS
(
    (DriverID),
    (DeliveryStatus),
    ()
);
GO

/*------------------------------------------------------------
  7.19 SUB-QUERIES (INNER, CORRELATED)
------------------------------------------------------------*/
-- Inner subquery: find deliveries above average fee.
SELECT *
FROM Deliveries
WHERE DeliveryFee >
(
    SELECT AVG(DeliveryFee)
    FROM Deliveries
);
GO

-- Correlated subquery: count orders for each customer.
SELECT
    C.CustomerID,
    C.CustomerName,
    (
        SELECT COUNT(*)
        FROM Orders AS O
        WHERE O.CustomerID = C.CustomerID
    ) AS TotalOrders
FROM Customers AS C;
GO

/*------------------------------------------------------------
  7.20 EXISTS
------------------------------------------------------------*/
-- Show customers who have at least one order.
SELECT *
FROM Customers AS C
WHERE EXISTS
(
    SELECT 1
    FROM Orders AS O
    WHERE O.CustomerID = C.CustomerID
);
GO

/*------------------------------------------------------------
  7.21 CTE
------------------------------------------------------------*/
WITH DriverTotal AS
(
    SELECT
        DriverID,
        SUM(DeliveryFee) AS TotalFee
    FROM Deliveries
    GROUP BY DriverID
)
SELECT
    DR.DriverName,
    DT.TotalFee
FROM Drivers AS DR
INNER JOIN DriverTotal AS DT
    ON DR.DriverID = DT.DriverID;
GO

/*------------------------------------------------------------
  7.22 MERGE
------------------------------------------------------------*/
-- Practice table for MERGE.
IF OBJECT_ID('DriverBonusPractice', 'U') IS NOT NULL
    DROP TABLE DriverBonusPractice;

CREATE TABLE DriverBonusPractice
(
    DriverID INT PRIMARY KEY,
    Bonus DECIMAL(10,2)
);

INSERT INTO DriverBonusPractice VALUES
(1, 100), (2, 150), (6, 200);

MERGE DriverBonusPractice AS Target
USING
(
    SELECT DriverID, SUM(DeliveryFee) * 0.10 AS Bonus
    FROM Deliveries
    GROUP BY DriverID
) AS Source
ON Target.DriverID = Source.DriverID
WHEN MATCHED THEN
    UPDATE SET Bonus = Source.Bonus
WHEN NOT MATCHED BY TARGET THEN
    INSERT(DriverID, Bonus)
    VALUES(Source.DriverID, Source.Bonus);

SELECT * FROM DriverBonusPractice;
GO

/*------------------------------------------------------------
  7.23 BUILT-IN FUNCTIONS
------------------------------------------------------------*/
SELECT
    UPPER(CustomerName) AS UpperName,
    LOWER(CustomerName) AS LowerName,
    LEN(CustomerName) AS NameLength,
    GETDATE() AS CurrentDateTime
FROM Customers;
GO

/*------------------------------------------------------------
  7.24 CASE
------------------------------------------------------------*/
SELECT
    DeliveryID,
    DeliveryFee,
    CASE
        WHEN DeliveryFee >= 100 THEN 'High Fee'
        WHEN DeliveryFee >= 80 THEN 'Medium Fee'
        ELSE 'Low Fee'
    END AS FeeCategory
FROM Deliveries;
GO

/*------------------------------------------------------------
  7.25 IIF
------------------------------------------------------------*/
SELECT
    DeliveryID,
    DeliveryFee,
    IIF(DeliveryFee >= 100, 'High', 'Normal') AS FeeType
FROM Deliveries;
GO

/*------------------------------------------------------------
  7.26 COALESCE & ISNULL
------------------------------------------------------------*/
SELECT
    CustomerName,
    ISNULL(Email, 'No Email') AS EmailUsingISNULL,
    COALESCE(Email, Phone, 'No Contact') AS FirstAvailableContact
FROM Customers;
GO

/*------------------------------------------------------------
  7.27 WHILE
------------------------------------------------------------*/
DECLARE @Counter INT = 1;

WHILE @Counter <= 5
BEGIN
    PRINT 'Counter = ' + CAST(@Counter AS VARCHAR(10));
    SET @Counter = @Counter + 1;
END;
GO

/*------------------------------------------------------------
  7.28 GROUPING FUNCTION
------------------------------------------------------------*/
SELECT
    DriverID,
    DeliveryStatus,
    SUM(DeliveryFee) AS TotalFee,
    GROUPING(DriverID) AS IsDriverTotal,
    GROUPING(DeliveryStatus) AS IsStatusTotal
FROM Deliveries
GROUP BY ROLLUP(DriverID, DeliveryStatus);
GO

/*------------------------------------------------------------
  7.29 RANKING FUNCTION
------------------------------------------------------------*/
SELECT
    DriverID,
    SUM(DeliveryFee) AS TotalFee,
    ROW_NUMBER() OVER(ORDER BY SUM(DeliveryFee) DESC) AS RowNumberValue,
    RANK() OVER(ORDER BY SUM(DeliveryFee) DESC) AS RankValue,
    DENSE_RANK() OVER(ORDER BY SUM(DeliveryFee) DESC) AS DenseRankValue
FROM Deliveries
GROUP BY DriverID;
GO

/*------------------------------------------------------------
  7.30 IF ELSE & PRINT
------------------------------------------------------------*/
DECLARE @TotalFee DECIMAL(10,2);
SELECT @TotalFee = SUM(DeliveryFee) FROM Deliveries;

IF @TotalFee > 1000
    PRINT 'Delivery revenue is above 1000.';
ELSE
    PRINT 'Delivery revenue is 1000 or below.';
GO

/*------------------------------------------------------------
  7.31 TRY CATCH
------------------------------------------------------------*/
BEGIN TRY
    -- This intentionally causes an error.
    SELECT 10 / 0 AS Result;
END TRY
BEGIN CATCH
    PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS VARCHAR(20));
    PRINT 'Error Message: ' + ERROR_MESSAGE();
END CATCH;
GO

/*------------------------------------------------------------
  7.32 GOTO
------------------------------------------------------------*/
DECLARE @Number INT = 10;

IF @Number = 10
    GOTO MyLabel;

PRINT 'This line will be skipped.';

MyLabel:
PRINT 'GOTO moved execution here.';
GO

/*------------------------------------------------------------
  7.33 WAITFOR
------------------------------------------------------------*/
-- WAITFOR DELAY pauses execution.
-- Uncomment to test a 2-second delay.
-- WAITFOR DELAY '00:00:02';
-- PRINT 'Two seconds completed.';
GO

/*------------------------------------------------------------
  7.34 sp_helptext
------------------------------------------------------------*/
-- Shows the SQL text used to create a stored procedure.
EXEC sp_helptext 'sp_AddCustomer';
GO

/*------------------------------------------------------------
  7.35 TRANSACTION WITH SAVEPOINT
------------------------------------------------------------*/
BEGIN TRANSACTION;

UPDATE Customers
SET Area = 'TransactionTest'
WHERE CustomerID = 1;

SAVE TRANSACTION MySavePoint;

UPDATE Customers
SET Area = 'SecondChange'
WHERE CustomerID = 2;

-- Undo only the changes after the savepoint.
ROLLBACK TRANSACTION MySavePoint;

-- Keep the first update.
COMMIT TRANSACTION;
GO


/*============================================================
  SECTION 08: INSERT DATA THROUGH STORED PROCEDURE
============================================================*/

EXEC sp_AddCustomer
    @CustomerName = 'Procedure Customer',
    @Phone = '01717777777',
    @Address = 'Dhaka',
    @Area = 'Banani',
    @Email = 'procedure@gmail.com';
GO

SELECT *
FROM Customers
WHERE Phone = '01717777777';
GO


/*============================================================
  SECTION 09: CHECK TABLE STRUCTURE, CONSTRAINTS, INDEXES,
             FUNCTIONS AND PROCEDURES
============================================================*/

-- Check table structure
EXEC sp_help 'Customers';
EXEC sp_help 'Orders';
GO

-- Check constraints and columns
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Customers';
GO

-- Check constraints
SELECT
    name AS ConstraintName,
    type_desc AS ConstraintType
FROM sys.objects
WHERE parent_object_id = OBJECT_ID('Customers')
AND type IN ('PK', 'UQ', 'F', 'C', 'D');
GO

-- Check indexes
SELECT
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id = OBJECT_ID('Customers');
GO

-- Check functions
SELECT
    name,
    type_desc
FROM sys.objects
WHERE type IN ('FN', 'IF', 'TF')
AND name LIKE 'fn_%';
GO

-- Check stored procedures
SELECT
    name,
    type_desc
FROM sys.objects
WHERE type = 'P'
AND name LIKE 'sp_%';
GO

-- Check triggers
SELECT
    name,
    type_desc
FROM sys.triggers;
GO

-- Check views
SELECT
    name
FROM sys.views;
GO

/*============================================================
  END OF DML
============================================================
*/