USE [DW_AdventureWorks2019]
GO
INSERT INTO [dbo].[Dim_Categoria] ([ProductCategoryID], [Name])
SELECT
	[ProductCategoryID],
	[Name]
FROM [AdventureWorks2019].[Production].[ProductCategory]
GO
INSERT INTO [dbo].[Dim_Subcategoria] ([ProductSubcategoryID], [Name], [FK_Categoria])
SELECT
	sc.[ProductSubcategoryID],
	sc.[Name],
	dc.[SK_Categoria]
FROM [AdventureWorks2019].[Production].[ProductSubcategory] sc
INNER JOIN [dbo].[Dim_Categoria] dc
	ON sc.[ProductCategoryID] = dc.[ProductCategoryID]
GO
INSERT INTO [dbo].[Dim_Producto] ([ProductID], [Name], [ProductNumber], [StandardCost], [FK_Subcategoria])
SELECT
	p.[ProductID],
	p.[Name],
	p.[ProductNumber],
	p.[StandardCost],
	dsc.[SK_Subcategoria]
FROM [AdventureWorks2019].[Production].[Product] p
LEFT JOIN [dbo].[Dim_Subcategoria] dsc
	ON p.[ProductSubcategoryID] = dsc.[ProductSubcategoryID]
GO
INSERT INTO [dbo].[Dim_Proveedor] ([VendorID], [AccountNumber], [Name], [CreditRating], [PreferredVendorStatus], [ActiveFlag])
SELECT
	[BusinessEntityID],
	[AccountNumber],
	[Name],
	[CreditRating],
	[PreferredVendorStatus],
	[ActiveFlag]
FROM [AdventureWorks2019].[Purchasing].[Vendor]
GO
INSERT INTO [dbo].[Dim_MetodoEnvio] ([ShipMethodID], [Name], [ShipBase], [ShipRate])
SELECT
	[ShipMethodID],
	[Name],
	[ShipBase],
	[ShipRate]
FROM [AdventureWorks2019].[Purchasing].[ShipMethod]
GO
INSERT INTO [dbo].[Dim_Empleado] ([BusinessEntityID], [NombreCompleto], [JobTitle], [OrganizationLevel])
SELECT
	e.[BusinessEntityID],
	p.[FirstName] + ' ' + p.[LastName],
	e.[JobTitle],
	e.[OrganizationLevel]
FROM [AdventureWorks2019].[HumanResources].[Employee] e
INNER JOIN [AdventureWorks2019].[Person].[Person] p
	ON e.[BusinessEntityID] = p.[BusinessEntityID]
GO
INSERT INTO [dbo].[Dim_Fecha] ([SK_Fecha], [Fecha], [Anio], [Semestre], [Trimestre], [Mes], [NombreMes], [NumeroSemana], [NombreDiaSemana])
SELECT DISTINCT
	CONVERT(INT, CONVERT(VARCHAR(8), poh.[OrderDate], 112)),
	CONVERT(DATE, poh.[OrderDate]),
	YEAR(poh.[OrderDate]),
	CASE WHEN MONTH(poh.[OrderDate]) <= 6 THEN 1 ELSE 2 END,
	DATEPART(QUARTER, poh.[OrderDate]),
	MONTH(poh.[OrderDate]),
	DATENAME(MONTH, poh.[OrderDate]),
	DATEPART(WEEK, poh.[OrderDate]),
	DATENAME(WEEKDAY, poh.[OrderDate])
FROM [AdventureWorks2019].[Purchasing].[PurchaseOrderHeader] poh
GO
INSERT INTO [dbo].[FT_Reabastecimiento_Logistico]
	([PurchaseOrderID], [PurchaseOrderDetailID], [FK_Fecha], [FK_Proveedor], [FK_MetodoEnvio], [FK_Empleado], [FK_Producto],
	 [OrderQty], [UnitPrice], [LineTotal], [Freight], [TaxAmt], [SubTotal], [TotalDue])
SELECT
	poh.[PurchaseOrderID],
	pod.[PurchaseOrderDetailID],
	df.[SK_Fecha],
	dp.[SK_Proveedor],
	dme.[SK_MetodoEnvio],
	de.[SK_Empleado],
	dpr.[SK_Producto],
	pod.[OrderQty],
	pod.[UnitPrice],
	pod.[LineTotal],
	poh.[Freight],
	poh.[TaxAmt],
	poh.[SubTotal],
	poh.[TotalDue]
FROM [AdventureWorks2019].[Purchasing].[PurchaseOrderHeader] poh
INNER JOIN [AdventureWorks2019].[Purchasing].[PurchaseOrderDetail] pod
	ON poh.[PurchaseOrderID] = pod.[PurchaseOrderID]
INNER JOIN [dbo].[Dim_Fecha] df
	ON CONVERT(INT, CONVERT(VARCHAR(8), poh.[OrderDate], 112)) = df.[SK_Fecha]
INNER JOIN [dbo].[Dim_Proveedor] dp
	ON poh.[VendorID] = dp.[VendorID]
INNER JOIN [dbo].[Dim_MetodoEnvio] dme
	ON poh.[ShipMethodID] = dme.[ShipMethodID]
INNER JOIN [dbo].[Dim_Empleado] de
	ON poh.[EmployeeID] = de.[BusinessEntityID]
INNER JOIN [dbo].[Dim_Producto] dpr
	ON pod.[ProductID] = dpr.[ProductID]
GO
