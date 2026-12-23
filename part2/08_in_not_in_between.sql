-- IN - value must match at least one item from the list
-- NOT IN- value must not match any item from the list
-- BETWEEN - value must be inside or within a range


-- SELECT name, category, price FROM products
-- WHERE category IN ('Electronics', 'Furniture');

-- SELECT name, category, price FROM products
-- WHERE category NOT IN ('Electronics', 'Furniture')

-- SELECT name, category, price FROM products
-- WHERE price BETWEEN 100 AND 2000;

SELECT name, category, price, stock FROM products
WHERE category IN ('Electronics', 'Furniture')
AND PRICE BETWEEN 1000 AND 10000;