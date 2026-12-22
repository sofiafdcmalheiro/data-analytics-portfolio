
-- 2. Date Field Optimization Review

SELECT ModifiedDate
FROM BusinessEntityAddress;

-- Depois correr esta query

ALTER TABLE BusinessEntityAddress
ALTER COLUMN ModifiedDate DATE NULL;

