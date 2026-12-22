
-- 4.  Completeness Scoring

-- 4.1 

SELECT
    p.FirstName,
    p.LastName,
    pP.PhoneNumber,
    eA.EmailAddress
FROM Person.Person AS p
LEFT JOIN Person.PersonPhone AS pP
    ON p.BusinessEntityID = pP.BusinessEntityID
LEFT JOIN Person.EmailAddress AS eA
    ON p.BusinessEntityID = eA.BusinessEntityID
WHERE eA.EmailAddress IS NULL  --quanto não tem nada na coluna
    OR LEN(LTRIM(RTRIM(eA.EmailAddress))) < 1 -- quando as strings tem de ser <1 para mostrar que não tem nada
    OR pP.PhoneNumber IS NULL
    OR LEN(LTRIM(RTRIM(pP.PhoneNumber))) < 1
    OR p.FirstName IS NULL
    OR LEN(LTRIM(RTRIM(p.FirstName))) < 1
    OR p.LastName IS NULL
    OR LEN(LTRIM(RTRIM(p.LastName))) < 1;


-- 4.2

-- % de First Name em falta

SELECT ROUND(
  100.0 *
  (SELECT COUNT(*) FROM Person.Person
   WHERE FirstName IS NULL OR LTRIM(RTRIM(FirstName)) = '')
  / (SELECT COUNT(*) FROM Person.Person), 2) AS Pct_FirstName_Missing;


 -- % de Last Name em falta

SELECT ROUND(
  100.0 *
  (SELECT COUNT(*) FROM Person.Person
   WHERE LastName IS NULL OR LTRIM(RTRIM(LastName)) = '')
  / (SELECT COUNT(*) FROM Person.Person), 2) AS Pct_LastName_Missing;


 -- % de email em falta

SELECT ROUND(
  100.0 *
  (SELECT COUNT(*) FROM Person.EmailAddress AS eA
   WHERE eA.EmailAddress IS NULL OR LTRIM(RTRIM(eA.EmailAddress)) = '')
  / (SELECT COUNT(*) FROM Person.Person), 2) AS Pct_Email_Missing;

 -- % de phone em falta

SELECT ROUND(
  100.0 *
     (SELECT count(*)  
        FROM Person.Person AS p
        LEFT JOIN Person.PersonPhone AS pP
            ON p.BusinessEntityID = pP.BusinessEntityID
        WHERE pP.PhoneNumber IS NULL
             OR LEN(LTRIM(RTRIM(pP.PhoneNumber))) < 1) 
      /
    (SELECT COUNT(*) FROM Person.Person), 3) AS Pct_Phone_Missing;



-- 4.3 completeness score per record

DROP VIEW IF EXISTS dbo.missing_data_person_view;
GO
CREATE VIEW missing_data_person_view AS (
SELECT
    p.FirstName,
    p.LastName,
    pp.PhoneNumber,
    eA.EmailAddress
FROM [Person].[Person] AS p
LEFT JOIN [Person].[EmailAddress] AS eA
	ON p.[BusinessEntityID] = eA.[BusinessEntityID]
LEFT JOIN [Person].[PersonPhone] AS pp
	ON p.[BusinessEntityID] = pp.[BusinessEntityID]);

SELECT
  v.*,
  100
  - 25 * (
      CASE WHEN v.FirstName   IS NULL OR LTRIM(RTRIM(v.FirstName))   = '' THEN 1 ELSE 0 END +
      CASE WHEN v.LastName    IS NULL OR LTRIM(RTRIM(v.LastName))    = '' THEN 1 ELSE 0 END +
      CASE WHEN v.PhoneNumber IS NULL OR LTRIM(RTRIM(v.PhoneNumber)) = '' THEN 1 ELSE 0 END +
      CASE WHEN v.EmailAddress IS NULL OR LTRIM(RTRIM(v.EmailAddress)) = '' THEN 1 ELSE 0 END
    ) AS CompletenessPct
FROM dbo.missing_data_person_view AS v;




-- 4.4 AVG completenss score

SELECT
  AVG(
      (CASE WHEN NULLIF(LTRIM(RTRIM(v.FirstName)), '')  IS NULL THEN 1 ELSE 0 END +
       CASE WHEN NULLIF(LTRIM(RTRIM(v.LastName)),  '')  IS NULL THEN 1 ELSE 0 END +
       CASE WHEN NULLIF(LTRIM(RTRIM(v.PhoneNumber)), '') IS NULL THEN 1 ELSE 0 END +
       CASE WHEN NULLIF(LTRIM(RTRIM(v.EmailAddress)), '') IS NULL THEN 1 ELSE 0 END
      ) / 4.0
  ) AS MediaCamposVazios
FROM missing_data_person_view AS v;
