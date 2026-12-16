-- Reconstructed from the final CS2071 report, pp. 7–10.
-- Formatting normalized; customer details replaced with synthetic values.
-- Run once in a new SQLite database.
PRAGMA foreign_keys = ON;

CREATE TABLE Customer (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    email TEXT UNIQUE,
    phone TEXT,
    address TEXT
);
CREATE TABLE Category (
    category_id INTEGER PRIMARY KEY,
    name TEXT
);
CREATE TABLE Product (
    product_id INTEGER PRIMARY KEY,
    name TEXT,
    price REAL,
    stock INTEGER CHECK (stock >= 0),
    category_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);
CREATE TABLE Orders (
    order_id INTEGER PRIMARY KEY,
    order_date TEXT,
    total_amount REAL,
    customer_id INTEGER,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
CREATE TABLE Order_Product (
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
CREATE TABLE Payment (
    payment_id INTEGER PRIMARY KEY,
    amount REAL,
    method TEXT,
    order_id INTEGER,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Customer VALUES (1, 'Demo Customer', 'customer@example.com', NULL, 'Jeddah');
INSERT INTO Category VALUES (1, 'Electronics');
INSERT INTO Product VALUES (1, 'Laptop', 3000, 10, 1);
INSERT INTO Product VALUES (2, 'Mouse', 100, 20, 1);
INSERT INTO Product VALUES (3, 'Keyboard', 200, 15, 1);
INSERT INTO Product VALUES (4, 'Monitor', 1200, 8, 1);
INSERT INTO Orders VALUES (1, '2026-04-28', 3000, 1);
INSERT INTO Order_Product VALUES (1, 1, 1);
INSERT INTO Payment VALUES (1, 3000, 'Card', 1);
