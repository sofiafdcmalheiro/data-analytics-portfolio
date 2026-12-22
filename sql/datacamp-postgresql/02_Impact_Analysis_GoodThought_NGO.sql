-- ============================================================================
-- Projeto DataCamp: Impact Analysis of GoodThought NGO Initiatives
-- Autora: Sofia Malheiro
-- Motor SQL: PostgreSQL
-- Certificado: https://www.datacamp.com/completed/statement-of-accomplishment/project/b58ade4f-df95-4808-8b8d-913ac48a2871
-- ============================================================================

-- 1) Top 5 projetos com maior montante total de doações (por tipo de doador)
-- highest_donation_assignments
SELECT
  a.assignment_name,
  a.region,
  ROUND(SUM(d.amount), 2) AS rounded_total_donation_amount,
  dn.donor_type
FROM assignments a
JOIN donations d ON d.assignment_id = a.assignment_id
JOIN donors   dn ON dn.donor_id     = d.donor_id
GROUP BY a.assignment_name, a.region, dn.donor_type
ORDER BY rounded_total_donation_amount DESC
LIMIT 5;

-- 2) Projeto com maior pontuação de impacto por região (com pelo menos 1 doação)
-- top_regional_impact_assignments
WITH donation_counts AS (
  SELECT
    d.assignment_id,
    COUNT(*) AS num_total_donations
  FROM donations d
  GROUP BY d.assignment_id
),
scored AS (
  SELECT
    a.assignment_name,
    a.region,
    a.impact_score,
    dc.num_total_donations,
    ROW_NUMBER() OVER (
      PARTITION BY a.region
      ORDER BY a.impact_score DESC, dc.num_total_donations DESC, a.assignment_name
    ) AS rn
  FROM assignments a
  JOIN donation_counts dc
    ON dc.assignment_id = a.assignment_id
)
SELECT
  assignment_name,
  region,
  impact_score,
  num_total_donations
FROM scored
WHERE rn = 1
ORDER BY region ASC;