

INSERT INTO products(name, category, price, stock, sku, description)
VALUES
     ('Bookshelf', 'Furniture', 42000.00, 10, 'FURN-004', 'Five-tier wooden bookshelf'),
  ('Sticky Notes', 'Stationery', 1200.00, 300, 'STAT-003', 'Pack of 6 assorted colour pads'),
  ('HD Webcam', 'Electronics', 24000.00, 0, 'ELEC-005', '1080p webcam with built-in microphone');


SELECT name, category, price, stock, sku FROM products
WHERE sku IN ('FURN-004', 'STAT-003', 'ELEC-005');