SELECT 
    ProductCategoryID,
    Name
FROM Production.ProductCategory;


SELECT 
    ProductSubcategoryID,
    Name,
    ProductCategoryID AS FK_Categoria
FROM Production.ProductSubcategory;


SELECT 
    ProductID,
    Name,
    ProductNumber,
    StandardCost,
    ProductSubcategoryID AS FK_Subcategoria
FROM Production.Product;


SELECT 
    BusinessEntityID AS VendorID,
    AccountNumber,
    Name,
    CreditRating,
    PreferredVendorStatus,
    ActiveFlag
FROM Purchasing.Vendor;


SELECT 
    ShipMethodID,
    Name,
    ShipBase,
    ShipRate
FROM Purchasing.ShipMethod;


SELECT 
    e.BusinessEntityID,
    CONCAT(p.FirstName, ' ', ISNULL(p.MiddleName + ' ', ''), p.LastName) AS NombreCompleto,
    e.JobTitle,
    e.OrganizationLevel
FROM HumanResources.Employee e
INNER JOIN Person.Person p ON e.BusinessEntityID = p.BusinessEntityID;


SELECT DISTINCT
    CONVERT(INT, CONVERT(VARCHAR(8), OrderDate, 112)) AS SK_Fecha,
    CONVERT(DATE, OrderDate) AS Fecha,
    DATEPART(YEAR, OrderDate) AS Anio,
    CASE 
        WHEN DATEPART(MONTH, OrderDate) <= 6 THEN 1 
        ELSE 2 
    END AS Semestre,
    DATEPART(QUARTER, OrderDate) AS Trimestre,
    DATEPART(MONTH, OrderDate) AS Mes,
    DATENAME(MONTH, OrderDate) AS NombreMes,
    DATEPART(WEEK, OrderDate) AS NumeroSemana,
    DATENAME(WEEKDAY, OrderDate) AS NombreDiaSemana
FROM Purchasing.PurchaseOrderHeader;

SELECT 
    poh.PurchaseOrderID,
    pod.PurchaseOrderDetailID,
    CONVERT(INT, CONVERT(VARCHAR(8), poh.OrderDate, 112)) AS FK_Fecha,
    poh.VendorID,
    poh.ShipMethodID,
    poh.EmployeeID AS BusinessEntityID,
    pod.ProductID,
    pod.OrderQty,
    pod.UnitPrice,
    pod.LineTotal,
    poh.Freight,
    poh.TaxAmt,
    poh.SubTotal,
    poh.TotalDue
FROM Purchasing.PurchaseOrderDetail pod
INNER JOIN Purchasing.PurchaseOrderHeader poh 
    ON pod.PurchaseOrderID = poh.PurchaseOrderID;