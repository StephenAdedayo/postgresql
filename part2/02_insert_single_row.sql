

INSERT INTO products(
    name,
    category,
    price,
    stock,
    sku,
    description
)
VALUES('Bluetooth Speaker', 'Electronics', 27500.00, 15, 'ELEC-004', 'Portable speaker with 12-hour battery life');

SELECT * FROM products WHERE sku = 'ELEC-004'