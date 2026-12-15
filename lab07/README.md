# Звіт до роботи

**Виконавець:** Бабтенко Демід Андрійович, група КН-32

## Тема: Фізична модель бази даних

### Мета роботи: створити базу і таблиці за логічною моделлю логістики та заповнити кожну таблицю не менше ніж 10 рядками.

---

### Виконання роботи

* Результати виконання завдання:
    1. База називається `logistics`. Скрипт лежить у файлі [`logistics.sql`](logistics.sql).
    1. Вісім таблиць з логічної моделі: `client`, `recipient`, `driver`, `warehouse`, `vehicle`, `shipment`, `orders`, `cargo`.
    1. У `client`, `driver`, `warehouse`, `vehicle` і `shipment` по 10 рядків. У `orders` і `cargo` по 12, бо в одного клієнта два замовлення, а в рейс `SP-1001` їдуть два вантажі.
    1. Дата замовлення не пізніша за дату рейсу, вага вантажу менша за вантажність машини. Водій Коваленко закріплений за двома машинами, решта за однією.

* Схема даних:

```sql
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
  FOREIGN KEY (driver_id) REFERENCES driver (driver_id)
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
  FOREIGN KEY (vehicle_id) REFERENCES vehicle (vehicle_id),
  FOREIGN KEY (wh_id) REFERENCES warehouse (wh_id)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  client_id INT NOT NULL,
  rec_id INT NOT NULL,
  status VARCHAR(30) NOT NULL,
  order_date DATE NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (client_id) REFERENCES client (client_id),
  FOREIGN KEY (rec_id) REFERENCES recipient (rec_id)
);

CREATE TABLE cargo (
  cargo_id INT PRIMARY KEY,
  order_id INT NOT NULL,
  sh_id INT NOT NULL,
  cargo_number VARCHAR(30) NOT NULL UNIQUE,
  description VARCHAR(255) NOT NULL,
  weight DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders (order_id),
  FOREIGN KEY (sh_id) REFERENCES shipment (sh_id)
);
```

* Зовнішні ключі ті самі, що на логічній схемі: `vehicle.driver_id`, `shipment.vehicle_id`, `shipment.wh_id`, `orders.client_id`, `orders.rec_id`, `cargo.order_id`, `cargo.sh_id`.

---

### Висновок:

- :question: Що зроблено в роботі: створив базу `logistics`, 8 таблиць і заповнив їх даними про перевезення.
- :question: Чи досягнуто мети роботи: так. У кожній таблиці щонайменше 10 рядків, ключі сходяться.
- :question: Які нові знання отримано: фізична модель — це вже `CREATE TABLE` і рядки, а не тільки типи на діаграмі.
- :question: Чи вдалось відповісти на всі питання задані в ході роботи: так. Схема даних є вище, повний скрипт у `logistics.sql`.
- :question: Чи вдалося виконати всі завдання: так. База, таблиці, дані і схема у звіті.
- :question: Чи виникли складності у виконанні завдання: таблицю замовлень не можна назвати `order`, бо це службове слово, тому вона називається `orders`.
- :question: Чи подобається такий формат здачі роботи (Feedback): так, скрипт можна одразу виконати.
- :question: Побажання для покращення (Suggestions): хотілося б одразу показати, в якій програмі викладач відкриває цю базу: MySQL чи інша.

---

Повернутися на [головну сторінку репозиторію](../README.md).
