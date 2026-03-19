CREATE DATABASE FishShop
use FishShop

CREATE TABLE [User]
(
	id INT PRIMARY KEY IDENTITY,
	username NVARCHAR(18) NOT NULL,
	password_hash NVARCHAR(255) NOT NULL,
	full_name NVARCHAR(255) NOT NULL,
	email NVARCHAR(80) NULL,
	phone NVARCHAR(12) NOT NULL,
	[role] NVARCHAR(20) NOT NULL,
	loyalty_card_number NVARCHAR(18) NULL,
	registation_date DATE,
	[address] NVARCHAR(MAX) NULL
)
INSERT INTO [User] (username, password_hash, full_name, email, phone, [role], loyalty_card_number, registation_date, [address])
VALUES ('user1', '1234', 'Петров Петр Петрович', 'petr@mail.ru', '+79261644568', 'Клиент', '001543', '2013-06-18', 'Moscow, Lenin Street, 12')
CREATE TABLE Supplier
(
	id INT PRIMARY KEY IDENTITY,
	[name] NVARCHAR(50) NOT NULL,
	contact_person NVARCHAR(80) NULL,
	phone NVARCHAR(12) NOT NULL,
	email NVARCHAR(80) NOT NULL,
	[address] NVARCHAR(80) NOT NULL
)
INSERT INTO Supplier([name], contact_person, phone, email, [address])
VALUES ('OOO Creep', 'Верещак Павел Алексеевич', '+79778551240', 'veresh@mail.ru', 'Podolsk, Old Street, 47')
CREATE TABLE LoyaltyCard
(
	id INT PRIMARY KEY IDENTITY,
	[user_id] INT FOREIGN KEY REFERENCES [User](id) NOT NULL,
	points INT NULL,
	issue_date DATE NOT NULL
)
INSERT INTO LoyaltyCard ([user_id], points, issue_date)
VALUES (1, 1800, '2018-06-22')
CREATE TABLE [Product]
(
	id INT PRIMARY KEY IDENTITY,
	[name] NVARCHAR(60) NOT NULL,
	category NVARCHAR(40) NOT NULL,
	price MONEY NULL,
	quantity_in_stock INT NULL,
	supplier_id INT FOREIGN KEY REFERENCES Supplier(id),
	[description] NVARCHAR(MAX) NULL,
	image_url NVARCHAR(MAX) NULL
)
INSERT INTO [Product] ([name], category, price, quantity_in_stock, supplier_id, [description], image_url)
VALUES ('Спиннинг: Creep R1-05', 'Удилища', 3600, 15, 1, 'Лучшее в своей категории! Тонкое и прочное, способное изловить морских чудовищ весом с кита!', 'i.pinimg.com/423a/h5/1/g5lhdf564gdhj54')
CREATE TABLE Employee
(
	id INT PRIMARY KEY IDENTITY,
	[user_id] INT FOREIGN KEY REFERENCES [User](id) NOT NULL,
	position NVARCHAR(30) NOT NULL,
	salary MONEY NOT NULL,
	hire_date DATE NOT NULL
)
INSERT INTO Employee([user_id], position, salary, hire_date)
VALUES (1, 'Продавец-кассир', 78000, '2013-08-07')
CREATE TABLE Inventory
(
	id INT PRIMARY KEY IDENTITY,
	product_id INT FOREIGN KEY REFERENCES [Product](id) NOT NULL,
	change_type NVARCHAR(40) NOT NULL,
	quantity_change INT NULL,
	[date] DATE NULL,
	employee_id INT FOREIGN KEY REFERENCES Employee(id) NOT NULL
)
INSERT INTO Inventory(product_id, change_type, quantity_change, [date], employee_id)
VALUES (1, 'Находится на складе', 14, '2018-04-17', 1)
CREATE TABLE [Order]
(
	id INT PRIMARY KEY IDENTITY,
	[user_id] INT FOREIGN KEY REFERENCES [User](id) NOT NULL,
	order_date DATE NOT NULL,
	total_price MONEY NOT NULL,
	[status] NVARCHAR(60) NOT NULL
)
INSERT INTO [Order]([user_id], order_date, total_price, [status])
VALUES (1, '2024-11-17', 6700, 'Подготовлено к отгрузке')
CREATE TABLE Order_Details
(
	id INT PRIMARY KEY IDENTITY,
	order_id INT FOREIGN KEY REFERENCES [Order](id),
	product_id INT FOREIGN KEY REFERENCES [Product](id),
	quantity INT NOT NULL,
	price MONEY NOT NULL
)
INSERT INTO Order_Details(order_id, product_id, quantity, price)
VALUES (1, 1, 2, 6000)
CREATE TABLE [Transaction]
(
	id INT PRIMARY KEY IDENTITY,
	order_id INT FOREIGN KEY REFERENCES [Order](id),
	amount INT NOT NULL,
	[date] DATE NOT NULL,
	payment_method NVARCHAR(40)
)
INSERT INTO [Transaction](order_id, amount, [date], payment_method)
VALUES (1, 3, '2024-11-15', 'Наличные')