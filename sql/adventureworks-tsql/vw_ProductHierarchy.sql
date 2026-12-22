CREATE VIEW dbo.vw_ProductHierarchy
AS
SELECT
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    p.ProductSubcategoryID,
    psc.Name AS ProductSubcategoryName,
    pc.ProductCategoryID,
    pc.Name AS ProductCategoryName
FROM Production.Product AS p
LEFT JOIN Production.ProductSubcategory AS psc
    ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory AS pc
    ON psc.ProductCategoryID = pc.ProductCategoryID;
GO