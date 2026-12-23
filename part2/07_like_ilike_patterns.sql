-- like - case sensitive pattern match
-- ilike - case insensitive pattern match
-- % - any no of chars
-- _ exactly one char


-- % anything can come after wireless
-- SELECT name, price FROM products
-- WHERE name LIKE 'Wireless%';

-- SELECT name, category, price FROM products
-- WHERE name ILIKE '%desk%';


SELECT name, category, description FROM products
where name ILIKE '%chair'
OR description ILIKE '%chair%'