
IF OBJECT_ID('dbo.vw_CustomerProfile','V') IS NOT NULL
    DROP VIEW dbo.vw_CustomerProfile;
GO

CREATE VIEW dbo.vw_CustomerProfile AS(
SELECT 
		sc.[CustomerID],
		sc.[PersonID],
		pp.FirstName,
		pp.LastName,
		phone.[PhoneNumber],
		ea.[EmailAddress]
FROM [Sales].[Customer] AS sc
LEFT JOIN [Person].[Person] AS pp
	ON sc.[PersonID] = pp.[BusinessEntityID]
LEFT JOIN [Person].[PersonPhone] AS phone
	ON pp.[BusinessEntityID] = phone.[BusinessEntityID]
LEFT JOIN [Person].[EmailAddress] AS ea
	ON pp.[BusinessEntityID] = ea.[BusinessEntityID]
WHERE ea.EmailAddress IS NOT NULL
    AND LEN(LTRIM(RTRIM(ea.EmailAddress))) > 1
	AND phone.PhoneNumber IS NOT NULL
    AND LEN(LTRIM(RTRIM(phone.PhoneNumber))) > 1
	AND pp.FirstName IS NOT NULL
    AND LEN(LTRIM(RTRIM(pp.FirstName))) > 1
	AND pp.LastName IS NOT NULL
    AND LEN(LTRIM(RTRIM(pp.LastName))) > 1);