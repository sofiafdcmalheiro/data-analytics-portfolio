WITH ProductYearlyRevenue AS (
        SELECT 
        [ProductName],
        YEAR ([OrderDate]) AS SalesYear,
        SUM ([NetRevenue]) AS AnnualRevenue
    FROM 
        Sales.vw_SalesSummary
    WHERE 
        YEAR ([OrderDate]) IN (2012, 2013, 2014) 
    GROUP BY 
        [ProductName], 
        YEAR ([OrderDate])
)
SELECT
    ProductName,
    -- Colunas de Receita Anual (Pivotagem)
    SUM(CASE WHEN SalesYear = 2012 THEN AnnualRevenue ELSE 0 END) AS Revenue_2012,
    SUM(CASE WHEN SalesYear = 2013 THEN AnnualRevenue ELSE 0 END) AS Revenue_2013,
    SUM(CASE WHEN SalesYear = 2014 THEN AnnualRevenue ELSE 0 END) AS Revenue_2014,

    -- NOVO: Coluna de Variação (2013 vs 2012)
    (SUM(CASE WHEN SalesYear = 2013 THEN AnnualRevenue ELSE 0 END) - 
     SUM(CASE WHEN SalesYear = 2012 THEN AnnualRevenue ELSE 0 END)) AS Diff_2013_vs_2012,

    -- NOVO: Coluna de Variação (2014 vs 2013)
    (SUM(CASE WHEN SalesYear = 2014 THEN AnnualRevenue ELSE 0 END) - 
     SUM(CASE WHEN SalesYear = 2013 THEN AnnualRevenue ELSE 0 END)) AS Diff_2014_vs_2013
FROM
    ProductYearlyRevenue
GROUP BY
    ProductName
HAVING 
    -- Filtro de Declínio Consistente (Receita 2014 < 2013 E Receita 2013 < 2012)
    SUM(CASE WHEN SalesYear = 2014 THEN AnnualRevenue ELSE 0 END) < SUM(CASE WHEN SalesYear = 2013 THEN AnnualRevenue ELSE 0 END)
    AND
    SUM(CASE WHEN SalesYear = 2013 THEN AnnualRevenue ELSE 0 END) < SUM(CASE WHEN SalesYear = 2012 THEN AnnualRevenue ELSE 0 END)
ORDER BY
    Revenue_2014 DESC;