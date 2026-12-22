CREATE OR ALTER VIEW [dbo].[vw_SalesSummary]
AS
SELECT
    -- Chaves e Identificadores
    H.SalesOrderID,
    H.OrderDate,
    H.CustomerID,
    H.SalesPersonID,
    H.TerritoryID,
    D.ProductID,

    -- Informações de Vendas (Receita)
    D.OrderQty,
    D.UnitPrice,
    D.UnitPriceDiscount,
    -- Cálculo da Receita Líquida (após descontos)
    (D.OrderQty * D.UnitPrice * (1 - D.UnitPriceDiscount)) AS NetRevenue,
    
    -- INFORMAÇÕES GEOGRÁFICAS ADICIONADAS
    T.Name AS TerritoryName,    -- Nome da Região/Território (e.g., "Northwest")
    T.CountryRegionCode AS Country, -- Código do País (e.g., "US", "CA")
    T.[Group] AS SalesGroup,    -- Agrupamento Geográfico (e.g., "North America", "Europe")
    
    -- Informações do Produto
    P.Name AS ProductName,
    PSC.Name AS ProductSubCategory,
    PC.Name AS ProductCategory

FROM 
    Sales.SalesOrderHeader AS H 
INNER JOIN 
    Sales.SalesOrderDetail AS D 
    ON H.SalesOrderID = D.SalesOrderID
INNER JOIN 
    Production.Product AS P 
    ON D.ProductID = P.ProductID
INNER JOIN
    Sales.SalesTerritory AS T -- JUNÇÃO ADICIONADA AQUI
    ON H.TerritoryID = T.TerritoryID
LEFT JOIN
    Production.ProductSubcategory AS PSC 
    ON P.ProductSubcategoryID = PSC.ProductSubcategoryID
LEFT JOIN
    Production.ProductCategory AS PC 
    ON PSC.ProductCategoryID = PC.ProductCategoryID
WHERE 
    H.SalesPersonID IS NOT NULL 
    -- Adicionar TRIM para remover espaços em branco, embora para um INT não seja estritamente necessário
    AND TRIM(CAST(H.SalesPersonID AS VARCHAR(10))) <> '';


    SELECT TOP 100 *
    FROM [dbo].[vw_SalesSummary]