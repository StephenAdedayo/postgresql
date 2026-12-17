

DROP TABLE IF EXISTS basics.products_basic;

CREATE TABLE basics.products_basic(

    id SERIAL PRIMARY KEY,
    -- STRING WITH MAX LENGTH OF 100 CHARS
    name VARCHAR(100) NOT NULL,
    description TEXT,
    stock INTEGER DEFAULT 0,
    -- STORE LARGER WHOLE NUMBER THAN INTEGER
    total_views BIGINT DEFAULT 0,

    -- EXACT DECIMAL VALUES
    -- 10 MEANS TOTAL DIGITS
    -- 2 MEANS TOTAL NUMBER AFTER DECIMAL POINT
    price NUMERIC(10,2),
    is_active BOOLEAN DEFAULT true
);


-- queries

INSERT INTO basics.products_basic (name, description, stock, total_views, price, is_active)
VALUES
('Product 1', 'product desc', 100, 1200, 2455.77, true);


SELECT * FROM basics.products_basic;

SELECT id, name, price, is_active
FROM basics.products_basic
WHERE is_active;