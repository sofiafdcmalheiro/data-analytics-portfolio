
-- 1. Customer Contact Completeness Audit 1ª parte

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
    OR LEN(LTRIM(RTRIM(pP.PhoneNumber))) < 1;


-- 1. Customer Contact Completeness Audit 2ª parte

SELECT
    p.FirstName,
    p.LastName,
    d.EmailAddress
FROM (
        SELECT EmailAddress
        FROM Person.EmailAddress
        GROUP BY EmailAddress
        HAVING COUNT(*) > 1) AS d
LEFT JOIN Person.EmailAddress AS e
  ON e.EmailAddress = d.EmailAddress
LEFT JOIN Person.Person AS p
  ON p.BusinessEntityID = e.BusinessEntityID;
