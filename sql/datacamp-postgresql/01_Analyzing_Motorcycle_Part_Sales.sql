-- ============================================================================
-- Projeto DataCamp: Analyzing Motorcycle Part Sales
-- Autora: Sofia Malheiro
-- Motor SQL: PostgreSQL
-- Certificado: https://www.datacamp.com/completed/statement-of-accomplishment/project/16747823-5229-4597-beae-059acadf408c
-- ============================================================================

-- Receita líquida (Wholesale) por linha de produto, mês e armazém (Jun–Ago 2021)
SELECT
    product_line,
    CASE
        WHEN EXTRACT(MONTH FROM date) = 6 THEN 'June'
        WHEN EXTRACT(MONTH FROM date) = 7 THEN 'July'
        WHEN EXTRACT(MONTH FROM date) = 8 THEN 'August'
    END AS month,
    warehouse,
    SUM(total) - SUM(payment_fee) AS net_revenue
FROM sales
WHERE client_type = 'Wholesale'
GROUP BY product_line, month, warehouse
ORDER BY product_line, month, net_revenue DESC;