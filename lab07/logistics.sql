DROP DATABASE IF EXISTS logistics;
CREATE DATABASE logistics CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE logistics;

CREATE TABLE client (
  client_id INT PRIMARY KEY,
  email VARCHAR(120) NOT NULL UNIQUE,
  phone VARCHAR(20) NOT NULL
);

CREATE TABLE recipient (
  rec_id INT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  phone VARCHAR(20) NOT NULL,
  address VARCHAR(200) NOT NULL
);

CREATE TABLE driver (
  driver_id INT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  ph_number VARCHAR(20) NOT NULL,
  license_id VARCHAR(30) NOT NULL UNIQUE,
  de_yrs INT NOT NULL
);

CREATE TABLE warehouse (
  wh_id INT PRIMARY KEY,
  wh_number VARCHAR(30) NOT NULL UNIQUE,
  city VARCHAR(80) NOT NULL,
  street VARCHAR(120) NOT NULL,
  bd_number VARCHAR(16) NOT NULL,
  weight_limit DECIMAL(10,2) NOT NULL
);

CREATE TABLE vehicle (
  vehicle_id INT PRIMARY KEY,
  driver_id INT NOT NULL,
  vehicle_number VARCHAR(20) NOT NULL UNIQUE,
  model VARCHAR(60) NOT NULL,
  capacity DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_vehicle_driver FOREIGN KEY (driver_id) REFERENCES driver (driver_id)
);

CREATE TABLE shipment (
  sh_id INT PRIMARY KEY,
  vehicle_id INT NOT NULL,
  wh_id INT NOT NULL,
  sp_number VARCHAR(30) NOT NULL UNIQUE,
  tm_left TIME NOT NULL,
  tm_come TIME NOT NULL,
  dt_out DATE NOT NULL,
  sh_status VARCHAR(30) NOT NULL,
  CONSTRAINT fk_shipment_vehicle FOREIGN KEY (vehicle_id) REFERENCES vehicle (vehicle_id),
  CONSTRAINT fk_shipment_warehouse FOREIGN KEY (wh_id) REFERENCES warehouse (wh_id)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  client_id INT NOT NULL,
  rec_id INT NOT NULL,
  status VARCHAR(30) NOT NULL,
  order_date DATE NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_orders_client FOREIGN KEY (client_id) REFERENCES client (client_id),
  CONSTRAINT fk_orders_recipient FOREIGN KEY (rec_id) REFERENCES recipient (rec_id)
);

CREATE TABLE cargo (
  cargo_id INT PRIMARY KEY,
  order_id INT NOT NULL,
  sh_id INT NOT NULL,
  cargo_number VARCHAR(30) NOT NULL UNIQUE,
  description VARCHAR(255) NOT NULL,
  weight DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_cargo_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
  CONSTRAINT fk_cargo_shipment FOREIGN KEY (sh_id) REFERENCES shipment (sh_id)
);

INSERT INTO client (client_id, email, phone) VALUES
  (1, 'olena.koval@gmail.com', '+380501001001'),
  (2, 'marta.shev@ukr.net', '+380501001002'),
  (3, 'andriy.boyko@gmail.com', '+380501001003'),
  (4, 'iryna.melnyk@gmail.com', '+380501001004'),
  (5, 'taras.lysenko@ukr.net', '+380501001005'),
  (6, 'sofia.bondar@gmail.com', '+380501001006'),
  (7, 'yuriy.tkach@gmail.com', '+380501001007'),
  (8, 'natalia.savchuk@ukr.net', '+380501001008'),
  (9, 'oleksandr.hnat@gmail.com', '+380501001009'),
  (10, 'khrystyna.roman@gmail.com', '+380501001010');

INSERT INTO recipient (rec_id, full_name, phone, address) VALUES
  (1, 'Павлик Остап Ігорович', '+380671110001', 'Львів, вул. Зелена, 18'),
  (2, 'Демчук Галина Петрівна', '+380671110002', 'Київ, вул. Саксаганського, 45'),
  (3, 'Федорів Марко Андрійович', '+380671110003', 'Одеса, вул. Дерибасівська, 9'),
  (4, 'Сидор Олена Василівна', '+380671110004', 'Дніпро, вул. Яворницького, 27'),
  (5, 'Кузьменко Ігор Тарасович', '+380671110005', 'Харків, вул. Сумська, 64'),
  (6, 'Білас Христина Олегівна', '+380671110006', 'Івано-Франківськ, вул. Незалежності, 11'),
  (7, 'Мороз Василь Романович', '+380671110007', 'Тернопіль, вул. Руська, 33'),
  (8, 'Яремчук Соломія Богданівна', '+380671110008', 'Ужгород, вул. Корзо, 6'),
  (9, 'Пилипчук Назар Сергійович', '+380671110009', 'Вінниця, вул. Соборна, 52'),
  (10, 'Козак Дарина Миколаївна', '+380671110010', 'Чернівці, вул. Головна, 88');

INSERT INTO driver (driver_id, full_name, ph_number, license_id, de_yrs) VALUES
  (1, 'Коваленко Андрій Петрович', '+380931200001', 'AB123456', 8),
  (2, 'Мельник Оксана Ігорівна', '+380931200002', 'AB123457', 5),
  (3, 'Шевченко Тарас Олегович', '+380931200003', 'AB123458', 12),
  (4, 'Бондар Марія Василівна', '+380931200004', 'AB123459', 3),
  (5, 'Ткачук Іван Романович', '+380931200005', 'AB123460', 9),
  (6, 'Кравчук Юлія Андріївна', '+380931200006', 'AB123461', 6),
  (7, 'Савчук Петро Миколайович', '+380931200007', 'AB123462', 15),
  (8, 'Лисенко Дарина Олегівна', '+380931200008', 'AB123463', 4),
  (9, 'Гнатюк Богдан Сергійович', '+380931200009', 'AB123464', 7),
  (10, 'Романюк Назар Іванович', '+380931200010', 'AB123465', 2);

INSERT INTO warehouse (wh_id, wh_number, city, street, bd_number, weight_limit) VALUES
  (1, 'WH-LVI-01', 'Львів', 'Городоцька', '120', 20000.00),
  (2, 'WH-KYV-01', 'Київ', 'Сім''ї Хохлових', '8', 25000.00),
  (3, 'WH-ODS-01', 'Одеса', 'Чорноморського козацтва', '15', 18000.00),
  (4, 'WH-DNP-01', 'Дніпро', 'Слобожанський', '31', 15000.00),
  (5, 'WH-KHR-01', 'Харків', 'Москалівська', '44', 16000.00),
  (6, 'WH-IFR-01', 'Івано-Франківськ', 'Промислова', '7', 8000.00),
  (7, 'WH-TER-01', 'Тернопіль', 'Об''їзна', '12', 9000.00),
  (8, 'WH-UZH-01', 'Ужгород', 'Гагаріна', '22', 7000.00),
  (9, 'WH-VIN-01', 'Вінниця', 'Київська', '90', 12000.00),
  (10, 'WH-CHV-01', 'Чернівці', 'Головна', '210', 10000.00);

INSERT INTO vehicle (vehicle_id, driver_id, vehicle_number, model, capacity) VALUES
  (1, 1, 'BC1001AA', 'Mercedes Sprinter', 1500.00),
  (2, 2, 'BC2002AA', 'Ford Transit', 1200.00),
  (3, 3, 'BC3003AA', 'MAN TGL', 5000.00),
  (4, 4, 'BC4004AA', 'Renault Master', 1400.00),
  (5, 5, 'BC5005AA', 'Iveco Daily', 1800.00),
  (6, 6, 'BC6006AA', 'Volkswagen Crafter', 1600.00),
  (7, 7, 'BC7007AA', 'Volvo FL', 7500.00),
  (8, 8, 'BC8008AA', 'GAZelle Next', 1500.00),
  (9, 9, 'BC9009AA', 'Isuzu NPR', 4000.00),
  (10, 1, 'BC1010AA', 'Mercedes Atego', 6000.00);

INSERT INTO shipment (sh_id, vehicle_id, wh_id, sp_number, tm_left, tm_come, dt_out, sh_status) VALUES
  (1, 1, 1, 'SP-1001', '08:00:00', '14:30:00', '2026-11-05', 'завершений'),
  (2, 3, 2, 'SP-1002', '06:30:00', '18:00:00', '2026-11-14', 'в дорозі'),
  (3, 2, 1, 'SP-1003', '09:00:00', '13:00:00', '2026-11-07', 'завершений'),
  (4, 7, 4, 'SP-1004', '05:00:00', '19:30:00', '2026-11-16', 'запланований'),
  (5, 4, 6, 'SP-1005', '10:00:00', '15:20:00', '2026-11-21', 'запланований'),
  (6, 5, 3, 'SP-1006', '07:15:00', '16:40:00', '2026-11-18', 'в дорозі'),
  (7, 6, 9, 'SP-1007', '08:40:00', '12:10:00', '2026-11-09', 'завершений'),
  (8, 8, 7, 'SP-1008', '11:00:00', '17:00:00', '2026-11-23', 'запланований'),
  (9, 9, 5, 'SP-1009', '06:00:00', '15:45:00', '2026-11-25', 'запланований'),
  (10, 10, 2, 'SP-1010', '07:00:00', '13:30:00', '2026-11-11', 'завершений');

INSERT INTO orders (order_id, client_id, rec_id, status, order_date, price) VALUES
  (1, 1, 3, 'оплачене', '2026-11-02', 2400.00),
  (2, 1, 5, 'в дорозі', '2026-11-10', 5800.50),
  (3, 2, 1, 'доставлене', '2026-11-04', 1350.00),
  (4, 3, 7, 'оплачене', '2026-11-12', 9100.00),
  (5, 4, 2, 'нове', '2026-11-18', 760.00),
  (6, 5, 8, 'в дорозі', '2026-11-15', 4200.00),
  (7, 6, 4, 'доставлене', '2026-11-06', 3100.00),
  (8, 7, 9, 'оплачене', '2026-11-20', 1500.00),
  (9, 8, 6, 'в дорозі', '2026-11-21', 6400.00),
  (10, 9, 10, 'нове', '2026-11-16', 980.00),
  (11, 10, 3, 'оплачене', '2026-11-08', 2750.00),
  (12, 4, 1, 'доставлене', '2026-11-01', 1900.00);

INSERT INTO cargo (cargo_id, order_id, sh_id, cargo_number, description, weight) VALUES
  (1, 1, 1, 'CRG-1001', 'Палети з керамічною плиткою', 180.00),
  (2, 2, 2, 'CRG-1002', 'Офісні стільці, 12 штук', 420.00),
  (3, 3, 3, 'CRG-1003', 'Коробки з дитячим одягом', 35.50),
  (4, 4, 4, 'CRG-1004', 'Насос і запасні частини', 860.00),
  (5, 5, 5, 'CRG-1005', 'Пакети з книгами', 22.00),
  (6, 6, 6, 'CRG-1006', 'Скляний посуд у дерев''яних ящиках', 260.00),
  (7, 7, 7, 'CRG-1007', 'Коробки із взуттям', 140.00),
  (8, 8, 8, 'CRG-1008', 'Косметика, 8 коробок', 55.00),
  (9, 9, 9, 'CRG-1009', 'Автозапчастини', 610.00),
  (10, 10, 8, 'CRG-1010', 'Пакети з кавою, 40 шт', 48.00),
  (11, 11, 10, 'CRG-1011', 'Побутова техніка, 6 коробок', 310.00),
  (12, 12, 1, 'CRG-1012', 'Постільна білизна', 28.00);
