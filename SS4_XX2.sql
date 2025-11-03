-- Tạo bảng CUSTOMERS
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- Tạo bảng PRODUCTS
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Tạo bảng ORDERS
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    product_id INT REFERENCES products(id),
    quantity INT,
    order_date DATE
);

-- Chèn dữ liệu vào bảng CUSTOMERS
INSERT INTO customers (name, city) VALUES
    ('An', 'Hà Nội'),
    ('Bình', 'HCM'),
    ('Cường', 'Đà Nẵng'),
    ('Dương', 'Hà Nội'),
    ('Em', 'HCM');

-- Chèn dữ liệu vào bảng PRODUCTS
INSERT INTO products (name, category, price) VALUES
    ('Laptop Dell', 'Electronics', 1500.00),
    ('Chuột Logitech', 'Electronics', 25.50),
    ('Bàn phím Razer', 'Electronics', 120.00),
    ('Tủ lạnh LG', 'Home Appliances', 800.00),
    ('Máy giặt Samsung', 'Home Appliances', 600.00);

-- Chèn dữ liệu vào bảng ORDERS
-- Lưu ý: Dữ liệu ngày tháng đang dùng định dạng YYYY-MM-DD
INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
    (1, 1, 2, '2025-10-01'),
    (2, 2, 5, '2025-10-02'),
    (3, 3, 3, '2025-10-03'),
    (1, 5, 1, '2025-10-05'),
    (4, 4, 1, '2025-10-06');

-- YC1
INSERT INTO orders(customer_id, product_id, quantity, order_date)
    values (5, 1, 1, '2025-10-10');
-- YC2
UPDATE orders set quantity = 3 where id = 1;
select * from orders where id = 1;
-- YC3
DELETE FROM orders where quantity = 0;
-- YC4
SELECT c.name, p.name, SUM(p.price*o.quantity) as "TongTien", o.order_date
    FROM orders o
JOIN products p on o.product_id = p.id
JOIN customers c on o.customer_id = c.id
GROUP BY c.name, p.name, o.order_date
ORDER BY "TongTien" DESC;
-- YC5
SELECT c.name, SUM(p.price*o.quantity) as "TongTien"
    FROM orders o
JOIN customers c on o.customer_id = c.id
JOIN products p on p.id = o.product_id
GROUP BY c.name
HAVING SUM(p.price*o.quantity) > 2000;

-- YC6
SELECT c.name as "customer_name", p.name as "product_name", p.category
    FROM orders
JOIN products p on orders.product_id = p.id
JOIN customers c on orders.customer_id = c.id
WHERE c.city LIKE 'HCM' AND p.category LIKE 'Electronics';

-- YC7
SELECT o.customer_id, c.name, SUM(p.price*o.quantity) as "TongTien"
    FROM orders o
JOIN customers c on c.id = o.customer_id
JOIN products p on p.id = o.product_id
GROUP BY o.customer_id, c.name
ORDER BY "TongTien" DESC
LIMIT 2;

-- YC8
SELECT p.name, p.price, p.category
    FROM orders o
LEFT JOIN products p on o.product_id = p.id
WHERE o.product_id IS NULL;

