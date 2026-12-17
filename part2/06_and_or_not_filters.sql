

-- AND -> every condition must be true 
-- 0R -> at least one condition must be true
-- NOT -> reverse or exclude a condition


-- SELECT name, category, price FROM products WHERE category = 'Electronics' AND price > 10000


-- SELECT name, category, price FROM products WHERE category = 'Electronics' OR category = 'Furniture'


-- SELECT name, category, price FROM products WHERE NOT category = 'Furniture'

-- SELECT name, category, price, stock FROM products 
-- WHERE (category = 'Electronics' OR category = 'Furniture') 
-- AND stock > 0;

SELECT name, price, is_active, stock FROM products
WHERE is_active = TRUE
AND (price < 1000 OR stock >= 100)