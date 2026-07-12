CREATE DATABASE [DW_AdventureWorks2019]
GO
USE [DW_AdventureWorks2019]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Fecha](
	[SK_Fecha] [int] NOT NULL,
	[Fecha] [date] NOT NULL,
	[Anio] [smallint] NOT NULL,
	[Semestre] [tinyint] NOT NULL,
	[Trimestre] [tinyint] NOT NULL,
	[Mes] [tinyint] NOT NULL,
	[NombreMes] [varchar](20) NOT NULL,
	[NumeroSemana] [tinyint] NOT NULL,
	[NombreDiaSemana] [varchar](15) NOT NULL,
 CONSTRAINT [PK_Dim_Fecha] PRIMARY KEY CLUSTERED 
(
	[SK_Fecha] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Categoria](
	[SK_Categoria] [int] IDENTITY(1,1) NOT NULL,
	[ProductCategoryID] [int] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Dim_Categoria] PRIMARY KEY CLUSTERED 
(
	[SK_Categoria] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Subcategoria](
	[SK_Subcategoria] [int] IDENTITY(1,1) NOT NULL,
	[ProductSubcategoryID] [int] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[FK_Categoria] [int] NOT NULL,
 CONSTRAINT [PK_Dim_Subcategoria] PRIMARY KEY CLUSTERED 
(
	[SK_Subcategoria] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Producto](
	[SK_Producto] [int] IDENTITY(1,1) NOT NULL,
	[ProductID] [int] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[ProductNumber] [nvarchar](25) NOT NULL,
	[StandardCost] [money] NOT NULL,
	[FK_Subcategoria] [int] NULL,
 CONSTRAINT [PK_Dim_Producto] PRIMARY KEY CLUSTERED 
(
	[SK_Producto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Proveedor](
	[SK_Proveedor] [int] IDENTITY(1,1) NOT NULL,
	[VendorID] [int] NOT NULL,
	[AccountNumber] [varchar](15) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[CreditRating] [tinyint] NOT NULL,
	[PreferredVendorStatus] [bit] NOT NULL,
	[ActiveFlag] [bit] NOT NULL,
 CONSTRAINT [PK_Dim_Proveedor] PRIMARY KEY CLUSTERED 
(
	[SK_Proveedor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_MetodoEnvio](
	[SK_MetodoEnvio] [int] IDENTITY(1,1) NOT NULL,
	[ShipMethodID] [int] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[ShipBase] [money] NOT NULL,
	[ShipRate] [money] NOT NULL,
 CONSTRAINT [PK_Dim_MetodoEnvio] PRIMARY KEY CLUSTERED 
(
	[SK_MetodoEnvio] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Dim_Empleado](
	[SK_Empleado] [int] IDENTITY(1,1) NOT NULL,
	[BusinessEntityID] [int] NOT NULL,
	[NombreCompleto] [nvarchar](100) NOT NULL,
	[JobTitle] [nvarchar](50) NOT NULL,
	[OrganizationLevel] [tinyint] NULL,
 CONSTRAINT [PK_Dim_Empleado] PRIMARY KEY CLUSTERED 
(
	[SK_Empleado] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[FT_Reabastecimiento_Logistico](
	[SK_Reabastecimiento] [int] IDENTITY(1,1) NOT NULL,
	[PurchaseOrderID] [int] NOT NULL,
	[PurchaseOrderDetailID] [int] NOT NULL,
	[FK_Fecha] [int] NOT NULL,
	[FK_Proveedor] [int] NOT NULL,
	[FK_MetodoEnvio] [int] NOT NULL,
	[FK_Empleado] [int] NOT NULL,
	[FK_Producto] [int] NOT NULL,
	[OrderQty] [smallint] NOT NULL,
	[UnitPrice] [money] NOT NULL,
	[LineTotal] [money] NOT NULL,
	[Freight] [money] NOT NULL,
	[TaxAmt] [money] NOT NULL,
	[SubTotal] [money] NOT NULL,
	[TotalDue] [money] NOT NULL,
 CONSTRAINT [PK_FT_Reabastecimiento_Logistico] PRIMARY KEY CLUSTERED 
(
	[SK_Reabastecimiento] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Dim_Subcategoria]  WITH CHECK ADD  CONSTRAINT [FK_Subcategoria_Categoria] FOREIGN KEY([FK_Categoria])
REFERENCES [dbo].[Dim_Categoria] ([SK_Categoria])
GO
ALTER TABLE [dbo].[Dim_Subcategoria] CHECK CONSTRAINT [FK_Subcategoria_Categoria]
GO
ALTER TABLE [dbo].[Dim_Producto]  WITH CHECK ADD  CONSTRAINT [FK_Producto_Subcategoria] FOREIGN KEY([FK_Subcategoria])
REFERENCES [dbo].[Dim_Subcategoria] ([SK_Subcategoria])
GO
ALTER TABLE [dbo].[Dim_Producto] CHECK CONSTRAINT [FK_Producto_Subcategoria]
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico]  WITH CHECK ADD  CONSTRAINT [FK_Reab_Fecha] FOREIGN KEY([FK_Fecha])
REFERENCES [dbo].[Dim_Fecha] ([SK_Fecha])
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico] CHECK CONSTRAINT [FK_Reab_Fecha]
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico]  WITH CHECK ADD  CONSTRAINT [FK_Reab_Proveedor] FOREIGN KEY([FK_Proveedor])
REFERENCES [dbo].[Dim_Proveedor] ([SK_Proveedor])
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico] CHECK CONSTRAINT [FK_Reab_Proveedor]
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico]  WITH CHECK ADD  CONSTRAINT [FK_Reab_MetodoEnvio] FOREIGN KEY([FK_MetodoEnvio])
REFERENCES [dbo].[Dim_MetodoEnvio] ([SK_MetodoEnvio])
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico] CHECK CONSTRAINT [FK_Reab_MetodoEnvio]
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico]  WITH CHECK ADD  CONSTRAINT [FK_Reab_Empleado] FOREIGN KEY([FK_Empleado])
REFERENCES [dbo].[Dim_Empleado] ([SK_Empleado])
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico] CHECK CONSTRAINT [FK_Reab_Empleado]
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico]  WITH CHECK ADD  CONSTRAINT [FK_Reab_Producto] FOREIGN KEY([FK_Producto])
REFERENCES [dbo].[Dim_Producto] ([SK_Producto])
GO
ALTER TABLE [dbo].[FT_Reabastecimiento_Logistico] CHECK CONSTRAINT [FK_Reab_Producto]
GO
