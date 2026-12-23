

-- null - missing value
-- only check with IS NULL OR IS NOT NULL

-- SELECT name, description AS desc FROM products
-- WHERE description IS NULL;

-- SELECT name, description AS desc FROM products
-- WHERE description IS NOT NULL;

SELECT name, description, is_active FROM products
WHERE is_active = TRUE AND description IS NULL;