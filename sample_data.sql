PRAGMA foreign_keys = ON;
INSERT INTO customers VALUES (1, 'Asha', '9000000001'), (2, 'Ravi', '9000000002');
INSERT INTO categories VALUES (1, 'Bread'), (2, 'Cake');
INSERT INTO products (product_id, category_id, name, price) VALUES
    (1, 1, 'Milk bread', 45), (2, 2, 'Chocolate cake', 450);
INSERT INTO orders (order_id, customer_id) VALUES (1, 1), (2, 2);
INSERT INTO order_items VALUES (1, 1, 2, 45), (1, 2, 1, 450), (2, 1, 1, 45);
INSERT INTO payments (order_id, amount, method) VALUES (1, 540, 'upi');
