-- ============================================================================
-- Projeto DataCamp: Analyzing Students' Mental Health
-- Autora: Sofia Malheiro
-- Motor SQL: PostgreSQL
-- Certificado: https://www.datacamp.com/completed/statement-of-accomplishment/project/8a72a212-cfbb-4e57-a082-16855f1dee0c
-- ============================================================================

-- 1) Exploração inicial da tabela students
SELECT *
FROM students;

-- 2) Médias de depressão (PHQ-9), ligação social (SCS) e stress aculturativo (ASISS)
--    para estudantes internacionais, agrupadas por duração de estadia (anos)
SELECT
	stay,
	COUNT (*) AS count_int,
	ROUND(AVG(todep),2) AS average_phq,
	ROUND(AVG(tosc),2) AS average_scs,
	ROUND(AVG(toas),2) AS average_as
FROM students
WHERE inter_dom = 'Inter'
GROUP BY stay
ORDER BY stay DESC
LIMIT 9;