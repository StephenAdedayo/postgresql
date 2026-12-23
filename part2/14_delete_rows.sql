

-- INSERT INTO products(name, category, price, stock, sku, description)
-- VALUES('Wireless Earbuds', 'Electronics', 32000.00, 25, 'ELEC-006', 'Bluetooth earbuds with charging case');


SELECT name, category, sku FROM products
WHERE sku = 'ELEC-006';

DELETE FROM products WHERE sku = 'ELEC-006';

SELECT name, category, sku FROM products
WHERE sku = 'ELEC-006';

