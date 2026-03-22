PRAGMA foreign_keys = ON;

-- 1. ОЧИЩЕННЯ
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS pizza_ingredients;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS ingredients;
DROP TABLE IF EXISTS pizzas;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS couriers;
DROP TABLE IF EXISTS order_statuses;
DROP TABLE IF EXISTS delivery_zones;

-- 2. СТРУКТУРА ТАБЛИЦЬ
CREATE TABLE categories (category_id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL);
CREATE TABLE order_statuses (status_id INTEGER PRIMARY KEY AUTOINCREMENT, status_name TEXT);
CREATE TABLE delivery_zones (zone_id INTEGER PRIMARY KEY AUTOINCREMENT, zone_name TEXT, delivery_fee REAL);

CREATE TABLE pizzas (
    pizza_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category_id INTEGER,
    size_cm INTEGER,
    base_price REAL,
    is_vegan BOOLEAN,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE ingredients (
    ingredient_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price_per_unit REAL,
    unit_type TEXT,
    stock_balance REAL
);

CREATE TABLE clients (
    client_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT,
    phone TEXT UNIQUE,
    email TEXT,
    address TEXT,
    bonus_balance INTEGER DEFAULT 0,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE couriers (
    courier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT,
    last_name TEXT,
    vehicle_type TEXT,
    phone TEXT,
    rating REAL DEFAULT 5.0
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    client_id INTEGER,
    courier_id INTEGER,
    status_id INTEGER,
    zone_id INTEGER,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_sum REAL,
    FOREIGN KEY (client_id) REFERENCES clients(client_id),
    FOREIGN KEY (courier_id) REFERENCES couriers(courier_id),
    FOREIGN KEY (status_id) REFERENCES order_statuses(status_id),
    FOREIGN KEY (zone_id) REFERENCES delivery_zones(zone_id)
);

CREATE TABLE pizza_ingredients (
    pizza_id INTEGER,
    ingredient_id INTEGER,
    quantity_required REAL,
    PRIMARY KEY (pizza_id, ingredient_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id),
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id)
);

CREATE TABLE order_items (
    order_id INTEGER,
    pizza_id INTEGER,
    quantity INTEGER DEFAULT 1,
    subtotal REAL,
    PRIMARY KEY (order_id, pizza_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (pizza_id) REFERENCES pizzas(pizza_id)
);

-- 3. ЗАПОВНЕННЯ ДАНИМИ
INSERT INTO categories (name) VALUES ('Classic'), ('Meat'), ('Spicy'), ('Sea Food'), ('Veggie'), ('Cheese Lovers');
INSERT INTO order_statuses (status_name) VALUES ('Pending'), ('Baking'), ('Delivering'), ('Completed'), ('Cancelled');
INSERT INTO delivery_zones (zone_name, delivery_fee) VALUES ('Center', 0.0), ('North', 45.0), ('South', 50.0), ('Suburbs', 120.0);

INSERT INTO pizzas (name, category_id, size_cm, base_price, is_vegan) VALUES 
('Verberita', 1, 30, 150.0, 0), 
('Ostaproni Hot', 3, 40, 280.0, 0), 
('Four Verbs Deluxe', 6, 30, 240.0, 0), 
('Frutti di Ostape', 4, 35, 350.0, 0), 
('Ryasne Party', 5, 30, 180.0, 1), 
('BBQ Ostap', 2, 40, 310.0, 0),
('Verbitskiy Supreme', 3, 35, 295.0, 0), 
('OstapVacBAN', 1, 30, 215.0, 0),
('Carbonara Verb', 2, 30, 260.0, 0),
('Mushroom Magic', 5, 35, 190.0, 1),
('Peperoni Blast', 1, 40, 320.0, 0),
('Salmon Dream', 4, 30, 380.0, 0);

INSERT INTO ingredients (name, price_per_unit, unit_type, stock_balance) VALUES 
('Mozzarella Cheese', 0.5, 'gram', 15000), 
('Tomato Sauce', 0.1, 'ml', 20000), 
('Pepperoni Slices', 1.2, 'piece', 5000), 
('Chili Pepper', 2.5, 'piece', 1000), 
('Tiger Prawns', 15.0, 'piece', 400), 
('Chicken Fillet', 0.8, 'gram', 8000),
('Pineapple cubes', 0.4, 'gram', 3000), 
('Parmesan', 0.9, 'gram', 2500),
('Mushrooms', 0.3, 'gram', 5000),
('Bacon', 1.1, 'gram', 4000),
('Onion Red', 0.1, 'gram', 2000),
('Salmon Slice', 18.0, 'piece', 300);

INSERT INTO pizza_ingredients (pizza_id, ingredient_id, quantity_required) VALUES 
(1, 1, 250), (1, 2, 100), (2, 1, 200), (2, 3, 25), (2, 4, 5), (3, 1, 300), (3, 8, 50),
(9, 1, 150), (9, 10, 80), (9, 8, 30), (10, 9, 120), (10, 2, 100), (10, 11, 20),
(11, 1, 200), (11, 3, 40);

INSERT INTO couriers (first_name, last_name, vehicle_type, phone, rating) VALUES 
('Jeffrey', 'Epstein', 'Bicycle', '0661112233', 1.5),
('Lamine', 'Yamal', 'Electric Scooter', '0990008877', 4.9),
('Hansi', 'Flick', 'Car', '0507775544', 4.8),
('Max', 'Verstappen', 'F1 Car', '0331111111', 5.0),
('Lionel', 'Messi', 'Bus', '0101010101', 5.0),
('Cristiano', 'Ronaldo', 'Jet', '0707070707', 4.7),
('Erling', 'Haaland', 'Tractor', '0909090909', 4.9),
('Kylian', 'Mbappe', 'Turbo Scooter', '0000000001', 4.5),
('Oleksandr', 'Usyk', 'Tank', '0171111111', 5.0),
('Vitaliy', 'Klychko', 'Bicycle', '0441112233', 4.6);

INSERT INTO clients (first_name, last_name, phone, email, bonus_balance) VALUES 
('Ivan', 'Petrenko', '0971112233', 'ivan@test.com', 50),
('Ostap', 'Verbitskiy', '0963434343', 'ostap@pizza.ua', 200),
('Charlie', 'Kirk', '555-0202', 'charlie@tpusa.com', 0),
('Osama', 'Bin Laden', '0911091109', 'cave@hideout.af', 911),
('Andriy', 'Shevchenko', '0671111111', 'sheva7@ukr.net', 700),
('Oleksandr', 'Zinchenko', '0672222222', 'zinchenko@arsenal.com', 350),
('Serhiy', 'Rebrov', '0673333333', 'rebrov@uaf.ua', 100),
('Vitaliy', 'Mykolenko', '0674444444', 'everton_v@ukr.net', 50),
('Mykhailo', 'Mudryk', '0675555555', 'misha10@chelsea.com', 0),
('Viktor', 'Tsygankov', '0676666666', 'viktor_girona@gmail.com', 220),
('Artem', 'Dovbyk', '0677777777', 'artem_goal@pichichi.es', 400),
('Ilya', 'Zabarnyi', '0678888888', 'zaba_bournemouth@gmail.com', 120),
('Georgiy', 'Sudakov', '0679999999', 'sudakov_shakhtar@donetsk.ua', 80),
('Anatoliy', 'Trubin', '0670000000', 'trubin_benfica@pt.com', 150),
('Taras', 'Stepanenko', '0671234567', 'taras@shakhtar.com', 300);

INSERT INTO orders (client_id, courier_id, status_id, zone_id, total_sum) VALUES 
(1, 2, 4, 1, 300.0), (2, 1, 4, 4, 850.0), (4, 4, 3, 2, 1200.0),
(5, 3, 4, 1, 450.0), (6, 5, 4, 2, 620.0), (7, 2, 3, 1, 240.0),
(8, 7, 2, 3, 580.0), (9, 8, 1, 4, 1100.0), (10, 4, 4, 1, 310.0),
(11, 6, 4, 2, 750.0), (12, 1, 5, 3, 0.0), (13, 9, 4, 1, 215.0),
(14, 3, 4, 4, 980.0), (15, 5, 4, 2, 540.0), (5, 4, 4, 1, 300.0);

INSERT INTO order_items (order_id, pizza_id, quantity, subtotal) VALUES 
(1, 1, 2, 300.0), (2, 4, 2, 700.0), (2, 2, 1, 280.0), (3, 7, 4, 1180.0),
(4, 1, 3, 450.0), (5, 6, 2, 620.0), (6, 3, 1, 240.0), (7, 2, 2, 560.0),
(8, 4, 2, 700.0), (9, 6, 1, 310.0), (10, 11, 2, 640.0), (12, 8, 1, 215.0),
(13, 12, 2, 760.0), (14, 9, 2, 520.0), (15, 1, 2, 300.0);

-- 4. ТРИГЕРИ
CREATE TRIGGER check_unique_pizza_in_order
BEFORE INSERT ON order_items
FOR EACH ROW
WHEN EXISTS (SELECT 1 FROM order_items WHERE order_id = NEW.order_id AND pizza_id = NEW.pizza_id)
BEGIN
    SELECT RAISE(ABORT, 'This pizza is already in this order');
END;

CREATE TRIGGER update_client_bonuses_after_order
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
    UPDATE clients
    SET bonus_balance = bonus_balance + (NEW.total_sum * 0.1)
    WHERE client_id = NEW.client_id;
END;

CREATE INDEX idx_orders_client_id ON orders(client_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_pizzas_category_id ON pizzas(category_id);   

-- ТРИГЕР 1 приклад --
SELECT 'ВЖЕ Є В БАЗІ:' as status, * FROM order_items WHERE order_id = 1 AND pizza_id = 1;

INSERT INTO order_items (order_id, pizza_id, quantity, subtotal) 
VALUES (1, 1, 5, 750.0);


-- ТРИГЕР 2 приклад --
SELECT first_name, bonus_balance FROM clients WHERE client_id = 1;

-- Створюємо нове замовлення для Івана на суму 1000 грн
INSERT INTO orders (client_id, courier_id, status_id, zone_id, total_sum) 
VALUES (1, 2, 1, 1, 1000.0);

-- Знову перевіряємо баланс Івана
SELECT first_name, bonus_balance FROM clients WHERE client_id = 1;

CREATE VIEW vegan_menu AS
SELECT name, base_price, size_cm
FROM pizzas
WHERE is_vegan = 1;
SELECT * FROM vegan_menu;

CREATE VIEW sum_region AS
SELECT SUM(total_sum) AS total_revenue
FROM orders
WHERE zone_id = (SELECT zone_id FROM delivery_zones WHERE zone_name = 'Center');

SELECT * from sum_region;

CREATE INDEX IF NOT EXISTS idx_clients_email ON clients(email);
CREATE INDEX IF NOT EXISTS idx_orders_zone_id ON orders(zone_id);


EXPLAIN QUERY PLAN
SELECT cl.first_name, cl.last_name, o.order_date, dz.zone_name
FROM clients cl
JOIN orders o ON cl.client_id = o.client_id
JOIN delivery_zones dz ON o.zone_id = dz.zone_id;


SELECT cl.first_name, cl.phone, o.total_sum, dz.zone_name
FROM clients cl
JOIN orders o USING(client_id)
JOIN delivery_zones dz USING(zone_id)
WHERE o.total_sum > 500 AND dz.delivery_fee > 0;

SELECT COUNT(*) AS total_orders FROM orders;


DROP INDEX IF EXISTS idx_orders_client_id;
EXPLAIN QUERY PLAN SELECT * FROM orders WHERE client_id = 5;

CREATE INDEX idx_orders_client_id ON orders(client_id);
EXPLAIN QUERY PLAN SELECT * FROM orders WHERE client_id = 5;