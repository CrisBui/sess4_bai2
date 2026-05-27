-- 1
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO products (name, category, price, stock) VALUES
('Laptop Dell', 'Electronics', 1500.00, 5),
('Chuột Logitech', 'Electronics', 25.50, 50),
('Bàn phím Razer', 'Electronics', 120.00, 20),
('Tủ lạnh LG', 'Home Appliances', 800.00, 3),
('Máy giặt Samsung', 'Home Appliances', 600.00, 2);

-- 2
INSERT INTO products (name, category, price, stock)
VALUES ('Điều hòa Panasonic', 'Home Appliances', 400.00, 10);

-- 3
UPDATE products
SET stock = 7
WHERE name = 'Laptop Dell';

-- 4
DELETE FROM products
WHERE stock = 0;

-- 5
SELECT * FROM products
ORDER BY price ASC;

-- 6
SELECT DISTINCT category
FROM products;

-- 7
SELECT * FROM products
WHERE price BETWEEN 100.00 AND 1000.00;

-- 8
SELECT * FROM products
WHERE name ILIKE '%LG%' OR name ILIKE '%Samsung%';

-- 9
SELECT * FROM products
ORDER BY price DESC
LIMIT 2;

SELECT * FROM products
LIMIT 2 OFFSET 1;
