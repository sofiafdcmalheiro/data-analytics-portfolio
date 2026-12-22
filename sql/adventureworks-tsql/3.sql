
-- 3. Denormalization Challenge – Unified Person View

CREATE VIEW unified_person_view AS (
SELECT 
	p.*,
	e.[EmailAddressID],
	pp.[PhoneNumber],
	ROW_NUMBER() OVER(
		PARTITION BY p.[BusinessEntityID]
		ORDER BY p.[ModifiedDate] DESC, p.[BusinessEntityID] DESC) AS most_recent_login
FROM [Person].[Person] AS p
LEFT JOIN [Person].[EmailAddress] AS e
	ON p.[BusinessEntityID] = e.[BusinessEntityID]
LEFT JOIN [Person].[PersonPhone] AS pp
	ON p.[BusinessEntityID] = pp.[BusinessEntityID]);