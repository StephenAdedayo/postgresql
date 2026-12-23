-- RETURNING - usually returns back the row immediately after inserting or updating

-- INSERT INTO products(name, category, price, stock, sku, description)
-- VALUES('Wireless Earbuds', 'Electronics', 32000.00, 25, 'ELEC-006', 'Bluetooth earbuds with charging case')
-- RETURNING id, name, category, price, stock, created_at;


-- UPDATE products
-- SET stock = stock + 11
-- WHERE sku = 'ELEC-006'
-- RETURNING id, name, stock;

DELETE FROM products
WHERE sku = 'ELEC-006'
RETURNING id, name, sku;


SELECT name, sku FROM products
WHERE sku = 'ELEC-006'