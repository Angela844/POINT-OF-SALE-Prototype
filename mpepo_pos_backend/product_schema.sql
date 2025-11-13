-- Table structure for products
CREATE TABLE products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price REAL NOT NULL
);

-- Sample data
INSERT INTO products (name, price) VALUES ('Soap Bar', 1.50);
INSERT INTO products (name, price) VALUES ('Washing Powder 2kg', 5.00);
INSERT INTO products (name, price) VALUES ('Onions (per kg)', 0.80);
INSERT INTO products (name, price) VALUES ('Tomatoes (per kg)', 1.20);
INSERT INTO products (name, price) VALUES ('Beef 1Kg', 8.00);
INSERT INTO products (name, price) VALUES ('Chicken 1kg', 7.00);
INSERT INTO products (name, price) VALUES ('Fresh Milk 1L', 2.00);
INSERT INTO products (name, price) VALUES ('Eggs Tray (30 pcs)', 5.50);
INSERT INTO products (name, price) VALUES ('Sugar 2Kg', 3.00);
INSERT INTO products (name, price) VALUES ('Rice 2Kg', 4.00);
INSERT INTO products (name, price) VALUES ('Cooking Oil 2L', 6.00);
INSERT INTO products (name, price) VALUES ('Bread (Standard loaf)', 1.20);
INSERT INTO products (name, price) VALUES ('Mineral Water 750ml', 0.80);
INSERT INTO products (name, price) VALUES ('Fanta Orange 500ml', 1.50);
INSERT INTO products (name, price) VALUES ('Coca-cola 500ml', 1.50);
