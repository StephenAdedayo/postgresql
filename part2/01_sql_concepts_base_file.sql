

CREATE EXTENSION IF NOT EXISTS pgcrypto;

DROP TABLE IF EXISTS products;

CREATE TABLE products(

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name TEXT NOT NULL,
    category TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    is_active BOOLEAN NOT NULL DEFAULT true,
    sku TEXT UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

INSERT INTO products(name, category, price, stock, is_active, sku, description)
VALUES
  ('Wireless Mouse', 'Electronics', 8500.00, 45, TRUE, 'ELEC-001', 'Ergonomic 2.4GHz wireless mouse'),
  ('Mechanical Keyboard', 'Electronics', 35000.00, 20, TRUE, 'ELEC-002', 'RGB backlit keyboard with blue switches'),
  ('USB-C Hub', 'Electronics', 18500.00, 0, FALSE, 'ELEC-003', '7-in-1 hub with HDMI and card reader'),
  ('Office Chair', 'Furniture', 95000.00, 8, TRUE, 'FURN-001', 'Adjustable mesh chair with lumbar support'),
  ('Standing Desk', 'Furniture', 180000.00, 5, TRUE, 'FURN-002', 'Height-adjustable electric desk'),
  ('A5 Notebook', 'Stationery', 2500.00, 200, TRUE, 'STAT-001', '200-page ruled hardcover notebook'),
  ('Gel Pen Pack', 'Stationery', 1800.00, 150, TRUE, 'STAT-002', 'Pack of 10 black gel pens'),
  ('Water Bottle', 'Accessories', 6000.00, 60, TRUE, 'ACC-001', '750ml stainless steel bottle'),
  ('Laptop Backpack', 'Accessories', 22000.00, 30, TRUE, 'ACC-002', 'Water-resistant bag for 15.6-inch laptops'),
  ('Desk Lamp', 'Furniture', 12500.00, 3, TRUE, 'FURN-003', 'LED lamp with three brightness levels');

  SELECT * FROM products