DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS televisions CASCADE;
DROP TABLE IF EXISTS remote_controllers CASCADE;
DROP TABLE IF EXISTS ci_modules CASCADE;
DROP TABLE IF EXISTS wall_brackets CASCADE;

CREATE TABLE users
(
	userId serial PRIMARY KEY NOT NULL,
	username varchar(255) NOT NULL,
	password varchar(255) NOT NULL,
	address  varchar(255) NOT NULL,
	role varchar(255) NOT NULL,
	payScale int,
	vacationDays int
);

CREATE TABLE products 
(
	id serial PRIMARY KEY NOT NULL,
	name varchar(255),
	brand varchar(255),
	price real,
	currentStock int,
	sold int,
	dateSold date,
	type varchar(255)
);

CREATE TABLE televisions 
(
	product_id int PRIMARY KEY,
	FOREIGN KEY (product_id) REFERENCES products(id),
	height real,
	width real,
	screenQuality varchar(255),
	screenType varchar(255),
	wifi boolean,
	smartTv boolean,
	voiceControl boolean,
	HDR boolean
);

CREATE TABLE remote_controllers 
(
	product_id int PRIMARY KEY,
	FOREIGN KEY (product_id) REFERENCES products(id),
	television_id int,
	FOREIGN KEY (television_id) REFERENCES televisions(product_id),
	smart boolean,
	batteryType varchar(255)
);

CREATE TABLE ci_modules 
(
	product_id int PRIMARY KEY,
	FOREIGN KEY (product_id) REFERENCES products(id),
	television_id int,
	FOREIGN KEY (television_id) REFERENCES televisions(product_id),
	provider varchar(255),
	encoding varchar(255)
);

CREATE TABLE wall_brackets
(
	product_id int PRIMARY KEY,
	FOREIGN KEY (product_id) REFERENCES products(id),
	television_id int,
	FOREIGN KEY (television_id) REFERENCES televisions(product_id),
	adjustable boolean,
	attachmentMethod varchar(255),
	height real,
	width real
);

INSERT INTO products (name, brand, price, currentStock, sold, type)
VALUES
	('QLED 4K', 'Samsung', 782.99, 9, 5, 'television'),
	('Bravia 8 OLED 4K', 'Sony', 1749.99, 13, 2, 'television'),
	('Super TV', 'Samsung', 999.99, 1, 9, 'television'),
	('Beste TV', 'Samsung', 1111.99, 2, 11, 'television'),
	('SolarCell Remote', 'Samsung', 49.99, 33, 7, 'remote_controller'),
	('KPN CI+ Module', 'KPN', 79.99, 15, 2, 'ci_module'),
	('No Gap Wall-Mount', 'Samsung', 127.50, 10, 5, 'wall_bracket');
	
INSERT INTO televisions (product_id, screenQuality, screenType, wifi, smartTv, voiceControl, HDR)
VALUES
	(1, '4K', 'QLED', true, true, true, true),
	(2, '4K', 'OLED', true, true, false, true),
	(3, '8K', 'QLED', true, true, false, true),
	(4, '8K', 'QLED', true, true, true, true);

INSERT INTO remote_controllers (product_id, smart, batteryType)
VALUES
	(5, true, 'AAA');

INSERT INTO ci_modules (product_id, provider, encoding)
VALUES
	(6, 'KPN', 'Encoding Type 1');

INSERT INTO wall_brackets (product_id, adjustable, attachmentMethod)
VALUES
	(7, true, 'bolts');

select * from televisions;
select * from remote_controllers;
select * from ci_modules;
select * from wall_brackets;