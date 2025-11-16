-----------------------------------------------------
-- CREATE DATABASE
-----------------------------------------------------
CREATE DATABASE Company;
GO

USE Company;
GO


-----------------------------------------------------
-- TABLE: Company
-----------------------------------------------------
CREATE TABLE Company (
    CompanyId INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName NVARCHAR(255) NOT NULL,
    Address NVARCHAR(500) NULL,
    ContactNumber NVARCHAR(50) NULL,
    Email NVARCHAR(255) NULL,
    Status BIT NOT NULL DEFAULT 1
);

select * from vw_Company
TRUNCATE TABLE Company;

-----------------------------------------------------
-- VIEW: vw_Company
-----------------------------------------------------
CREATE VIEW vw_Company AS
SELECT 
    CompanyId,
    CompanyName,
    Address,
    ContactNumber,
    Email,
    Status
FROM Company;
GO

select * from vw_Company

-----------------------------------------------------
-- SP: Insert Company
-----------------------------------------------------
CREATE PROCEDURE sp_InsertCompany
 @CompanyName NVARCHAR(255),
 @Address NVARCHAR(500),
 @ContactNumber NVARCHAR(50),
 @Email NVARCHAR(255)
AS
BEGIN
 INSERT INTO Company (CompanyName, Address, ContactNumber, Email)
 VALUES (@CompanyName, @Address, @ContactNumber, @Email);
END
GO

select * from sp_InsertCompany
-----------------------------------------------------
-- SP: Update Company
-----------------------------------------------------
CREATE PROCEDURE sp_UpdateCompany
 @CompanyId INT,
 @CompanyName NVARCHAR(255),
 @Address NVARCHAR(500),
 @ContactNumber NVARCHAR(50),
 @Email NVARCHAR(255),
 @Status BIT
AS
BEGIN
 UPDATE Company
 SET CompanyName = @CompanyName,
     Address = @Address,
     ContactNumber = @ContactNumber,
     Email = @Email,
     Status = @Status
 WHERE CompanyId = @CompanyId;
END
GO


-----------------------------------------------------
-- SP: Delete Company
-----------------------------------------------------
CREATE PROCEDURE sp_DeleteCompany
 @CompanyId INT
AS
BEGIN
 DELETE FROM Company WHERE CompanyId = @CompanyId;
END
GO


-----------------------------------------------------
-- SP: Get All Companies
-----------------------------------------------------
CREATE PROCEDURE sp_GetAllCompanies
AS
BEGIN
 SELECT * FROM vw_Company;
END
GO


-----------------------------------------------------
-- SP: Get Company By ID
-----------------------------------------------------
CREATE PROCEDURE sp_GetCompanyById
 @CompanyId INT
AS
BEGIN
 SELECT * FROM vw_Company WHERE CompanyId = @CompanyId;
END
GO

CREATE TABLE Tokens (
    TokenId INT IDENTITY(1,1) PRIMARY KEY,
    TokenWithDate DATETIME NOT NULL, -- removed DEFAULT GETDATE() to allow custom date
    ClientToken NVARCHAR(255) NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,
    RejectedQuantity INT NOT NULL DEFAULT 0,
    CompanyId INT NOT NULL,
    Status BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (CompanyId) REFERENCES Company(CompanyId)
);
GO

IF OBJECT_ID('vw_Tokens', 'V') IS NOT NULL
DROP VIEW vw_Tokens;
GO

CREATE VIEW vw_Tokens AS
SELECT 
    t.TokenId,
    t.TokenWithDate AS TokenDate,
    t.ClientToken,
    t.Quantity,
    t.RejectedQuantity,
    t.Status,
    c.CompanyName,
    t.CompanyId
FROM Token t
INNER JOIN Company c ON t.CompanyId = c.CompanyId;
GO

 select * from vw_Tokens
--- inset tokens

CREATE PROCEDURE sp_InsertTokens
 @ClientToken NVARCHAR(255),
 @TokenDate DATETIME,           -- new parameter
 @Quantity INT,
 @RejectedQuantity INT,
 @CompanyId INT,
 @Status BIT = 1                -- optional, default Active
AS
BEGIN
 INSERT INTO Token (TokenWithDate, ClientToken, Quantity, RejectedQuantity, CompanyId, Status)
 VALUES (@TokenDate, @ClientToken, @Quantity, @RejectedQuantity, @CompanyId, @Status);
END
GO

select * from vw_Tokens

--- update token

IF OBJECT_ID('sp_UpdateTokens', 'P') IS NOT NULL
DROP PROCEDURE sp_UpdateTokens;
GO

CREATE PROCEDURE sp_UpdateTokens
    @TokenId INT,
    @ClientToken NVARCHAR(255),
    @TokenDate DATETIME,
    @Quantity INT,
    @RejectedQuantity INT,
    @CompanyId INT,
    @Status BIT
AS
BEGIN
    UPDATE Token
    SET 
        TokenWithDate = @TokenDate,
        ClientToken = @ClientToken,
        Quantity = @Quantity,
        RejectedQuantity = @RejectedQuantity,
        CompanyId = @CompanyId,
        Status = @Status
    WHERE TokenId = @TokenId;
END
GO

--- delete token 
IF OBJECT_ID('sp_DeleteTokens', 'P') IS NOT NULL
DROP PROCEDURE sp_DeleteTokens;
GO

CREATE PROCEDURE sp_DeleteTokens
    @TokenId INT
AS
BEGIN
    UPDATE Token
    SET Status = 0
    WHERE TokenId = @TokenId;
END
GO



-----------------------------------------------------
-- TABLE: Orders
-----------------------------------------------------
CREATE TABLE Orders (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    TokenId INT NOT NULL,
    ClientId INT NOT NULL,
    CompanyName NVARCHAR(255) NOT NULL,
    OrderName NVARCHAR(255) NOT NULL,
    OrderStatus NVARCHAR(50) NOT NULL DEFAULT 'Active',
    OrderQuantity INT NOT NULL DEFAULT 0,
    FOREIGN KEY (TokenId) REFERENCES Token(TokenId)
);
GO


-----------------------------------------------------
-- VIEW: vw_Orders
-----------------------------------------------------
CREATE VIEW vw_Orders AS
SELECT 
    o.OrderId,
    o.ClientId,
    o.CompanyName,
    o.OrderName,
    o.OrderStatus,
    o.OrderQuantity,
    t.ClientToken,
    t.TokenWithDate
FROM Orders o
INNER JOIN Token t ON o.TokenId = t.TokenId;
GO

select * from vw_Orders

-- Drop the procedure if it exists
IF OBJECT_ID('sp_InsertOrder', 'P') IS NOT NULL
    DROP PROCEDURE sp_InsertOrder;
GO

-- Create procedure
CREATE PROCEDURE sp_InsertOrder
    @TokenId INT,
    @ClientId INT,
    @CompanyName NVARCHAR(255),
    @OrderName NVARCHAR(255),
    @OrderQuantity INT,
    @OrderStatus NVARCHAR(50) = 'Active'
AS
BEGIN
    INSERT INTO Orders (TokenId, ClientId, CompanyName, OrderName, OrderQuantity, OrderStatus)
    VALUES (@TokenId, @ClientId, @CompanyName, @OrderName, @OrderQuantity, @OrderStatus);
END
GO



-----------------------------------------------------
-- SP: Update Order
-----------------------------------------------------
CREATE PROCEDURE sp_UpdateOrder
 @OrderId INT,
 @TokenId INT,
 @ClientId INT,
 @CompanyName NVARCHAR(255),
 @OrderName NVARCHAR(255),
 @OrderStatus NVARCHAR(50),
 @OrderQuantity INT
AS
BEGIN
 UPDATE Orders
 SET TokenId = @TokenId,
     ClientId = @ClientId,
     CompanyName = @CompanyName,
     OrderName = @OrderName,
     OrderStatus = @OrderStatus,
     OrderQuantity = @OrderQuantity
 WHERE OrderId = @OrderId;
END
GO


-----------------------------------------------------
-- SP: Delete Order
-----------------------------------------------------
CREATE PROCEDURE sp_DeleteOrder
 @OrderId INT
AS
BEGIN
 DELETE FROM Orders WHERE OrderId = @OrderId;
END
GO


-----------------------------------------------------
-- SP: Get All Orders
-----------------------------------------------------
CREATE PROCEDURE sp_GetAllOrders
AS
BEGIN
 SELECT * FROM vw_Orders;
END
GO


-----------------------------------------------------
-- SP: Get Order By ID
-----------------------------------------------------
CREATE PROCEDURE sp_GetOrderById
 @OrderId INT
AS
BEGIN
 SELECT * FROM vw_Orders WHERE OrderId = @OrderId;
END
GO

