


SELECT name, price, stock, sku 
FROM products
WHERE SKU = 'ELEC-002';

UPDATE products
SET price = '20000',
stock = '10'
WHERE SKU = 'ELEC-002';

SELECT name, price, stock, sku 
FROM products
WHERE SKU = 'ELEC-002';