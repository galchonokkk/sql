CREATE TABLE Supplier(
 supplier_id INT PRIMARY KEY IDENTITY, supplier_name NVARCHAR(MAX) NOT NULL,
 supplier_contact_info NVARCHAR(MAX) NOT NULL, supplier_address NVARCHAR(MAX) NOT NULL
)
INSERT INTO Supplier(supplier_name, supplier_contact_info, supplier_address)
VALUES ('ООО Мясник', '+74953249899', 'Подольск, ул. Курсантов, 8к1')
CREATE TABLE Statuses
( status_id INT PRIMARY KEY IDENTITY,
 status_name NVARCHAR(30) NOT NULL)
 INSERT INTO Stasuses(status_name)
 VALUES ('В исполнении')
CREATE TABLE Rejection_Reason(
 rejection_id INT PRIMARY KEY IDENTITY, rejection_reason_name NVARCHAR(40) NOT NULL,
 rejection_reason_description NVARCHAR(MAX) NOT NULL)
INSERT INTO Rejection_Reason(rejection_reason_name, rejection_reason_description)
VALUES ('Техническая неисправность', 'В системе произошла ошибка. Попробуйте позже')
CREATE TABLE Ingredient
( ingredient_id INT PRIMARY KEY IDENTITY,
 ingredient_name NVARCHAR(30) NOT NULL, is_allergen BIT NOT NULL,
 is_vegan BIT NOT NULL, stock_level INT NULL,
 minimum_required INT NOT NULL)
 INSERT INTO Ingredient(ingredient_id, is_allergen, is_vegan, stock_level)
 VALUES ('Колбаса', 1, 0, 1400)
CREATE TABLE Supply_Request(
 request_id INT PRIMARY KEY IDENTITY, ingredient_id INT REFERENCES Ingredient(ingredient_id),
 supplier_id INT REFERENCES Supplier(supplier_id), request_date DATE NOT NULL,
 status_id INT REFERENCES Statuses(status_id), quantity_request NVARCHAR(MAX) NOT NULL,
 rejection_id INT REFERENCES Rejection_Reason(rejection_id))
INSERT INTO Supply_Request(ingredient_id, supplier_id, request_date, status_id, rejection_id)
VALUES (1, 1, '2024-02-11', 1, 1)
CREATE TABLE Pizza_Size(
 size_id INT PRIMARY KEY IDENTITY, size_name NVARCHAR(20) NOT NULL
)
INSERT INTO Pizza_Size(size_name)
VALUES ('32')
CREATE TABLE Pizza_Category
( pizza_category_id INT PRIMARY KEY IDENTITY,
 category_name NVARCHAR(200) NOT NULL)
 INSERT INTO Pizza_Category(category_name)
 VALUES ('Традиционная')
CREATE TABLE Pizza(
 pizza_id INT PRIMARY KEY IDENTITY, pizza_name NVARCHAR(40) NOT NULL,
 pizza_description NVARCHAR(MAX) NOT NULL, pizza_base_price MONEY NOT NULL,
 is_special_offer BIT NOT NULL, size_id INT REFERENCES Pizza_Size(size_id),
 pizza_category_id INT REFERENCES Pizza_Category(pizza_category_id))
 INSERT INTO Pizza(pizza_name, pizza_description, pizza_base_price, is_special_offer, size_id, pizza_category_id)
 VALUES ('Маргарита', 'Вкуснейшее тесто с лучшей колбасой', 1500, 0, 1, 1)
CREATE TABLE Pizza_Ingredient(
 pizza_ingredient_id INT PRIMARY KEY IDENTITY, pizza_id INT REFERENCES Pizza(pizza_id),
 ingredient_id INT REFERENCES Ingredient(ingredient_id), quantity_required INT NOT NULL
)
INSERT INTO Pizza_Ingredient(pizza_id, ingredient_id, quantity_required)
VALUES (1, 1, 12)
CREATE TABLE Loyalty
( loyalty_id INT PRIMARY KEY IDENTITY,
 loyalty_scores INT NULL)
 INSERT INTO Loyalty(loyalty_scores)
 VALUES (165)
CREATE TABLE Customer(
 customer_id INT PRIMARY KEY IDENTITY, customer_name NVARCHAR(30) NOT NULL,
 customer_email NVARCHAR(30) NOT NULL, customer_phone NVARCHAR(12) NOT NULL,
 customer_address NVARCHAR(MAX) NOT NULL, registation_date DATE NOT NULL,
 loyalty_id INT REFERENCES Loyalty(loyalty_id))
 INSERT INTO Customer(customer_name, customer_email, customer_phone, customer_address, registation_date)
 VALUES ('Филипп Григорьевич Плачунец', 'cryingbabe@gmail.kr', '+195334222', 'посёлок Звёздный, ул. Фонарей, 11', '2023-12-04')
CREATE TABLE Position(
 position_id INT PRIMARY KEY IDENTITY, title NVARCHAR(30) NOT NULL,
 position_description NVARCHAR(MAX) NOT NULL)
 INSERT INTO Position(title, position_description)
 VALUES ('заместитель директора по продажам', 'Решение всех вопросов низкой и средней важности')
CREATE TABLE Employment_Status(
 employment_status_id INT PRIMARY KEY IDENTITY, status_name NVARCHAR(40) NOT NULL,
 termination_reason NVARCHAR(70) NOT NULL)
 INSERT INTO Employment_Status(status_name, termination_reason)
 VALUES ('Не работает','Отпуск')
CREATE TABLE Employee(
 employee_id INT PRIMARY KEY IDENTITY, employee_name NVARCHAR(50) NOT NULL,
 position_id INT REFERENCES Position(position_id), contact_info NVARCHAR(12) NOT NULL,
 hire_date DATE NOT NULL, salary MONEY NOT NULL,
 employment_status_id INT REFERENCES Employment_Status(employment_status_id))
 INSERT INTO Employee(employee_name, position_id, contact_info, hire_date, salary, employment_status_id)
 VALUES ('Аргалия Иософич Ревербират', 1, '+3543532211', '2025-01-22', 156000, 1)
CREATE TABLE Employee_Documents(
 document_id INT PRIMARY KEY IDENTITY, employee_id INT REFERENCES Employee(employee_id),
 document_type NVARCHAR(30) NULL, issue_date DATE NULL
)
INSERT INTO Employee_Documents(employee_id, document_type, issue_date)
VALUES (1, 'Паспорт', '2024-12-26')
CREATE TABLE Application_Status
( application_status_id INT PRIMARY KEY IDENTITY,
 status_name NVARCHAR(30) NOT NULL)
 INSERT INTO Application_Status(status_name)
 VALUES ('Завершено')
CREATE TABLE Job_Application(
 application_id INT PRIMARY KEY IDENTITY, position_id INT REFERENCES Position(position_id),
 applicant_name NVARCHAR(40) NOT NULL, applicant_contact NVARCHAR(12) NOT NULL,
 application_status_id INT REFERENCES Application_Status(application_status_id))
 INSERT INTO Job_Application(position_id, applicant_name, applicant_contact, application_status_id)
 VALUES (1, 'Аргалия Иософич Ревербират', '+3543532211', 1)
CREATE TABLE Customer_Request(
 request_id INT PRIMARY KEY IDENTITY, customer_id INT REFERENCES Customer(customer_id),
 request_date DATE NOT NULL, subject_name NVARCHAR(40) NOT NULL,
 request_description NVARCHAR(MAX) NOT NULL, employee_id INT REFERENCES Employee(employee_id),
 status_id INT REFERENCES Statuses(status_id))
 INSERT INTO Customer_Request(customer_id, request_date, subject_name, request_description, employee_id, status_id)
 VALUES (1, '2024-12-28', 'Сухо', 'Абсолютно сухая пицца. Её замораживали?', 1, 1)
CREATE TABLE Orders(
 order_id INT PRIMARY KEY IDENTITY, customer_id INT REFERENCES Customer(customer_id),
 order_date DATETIME NOT NULL, status_id INT REFERENCES Statuses(status_id),
 total_price INT NOT NULL, rejection_reason_id INT REFERENCES Rejection_Reason(rejection_id)
)
INSERT INTO Orders(customer_id, order_date, status_id, total_price, rejection_reason_id)
VALUES (1, '2024-12-28', 1, 12540, 1)
CREATE TABLE Order_Pizza
( order_pizza_id INT PRIMARY KEY IDENTITY,
 order_id INT REFERENCES Orders(order_id),
 pizza_id INT REFERENCES
 Pizza(pizza_id), quantity INT NOT NULL
)
INSERT INTO Order_Pizza(order_id, pizza id, quantity)
VALUES (1, 1, 3)
CREATE TABLE Baking_Request
( baking_request_id INT PRIMARY KEY IDENTITY,
 order_id INT REFERENCES Orders(order_id), pizza_id INT REFERENCES Pizza(pizza_id),
 status_id INT REFERENCES Statuses(status_id), rejection_id INT REFERENCES Rejection_Reason(rejection_id)
)
INSERT INTO Baking_Request(order_id, pizza_id, status_id, rejection_id)
VALUES (1, 1, 1, 1)
CREATE TABLE Support_Request
( request_id INT PRIMARY KEY IDENTITY,
 customer_id INT REFERENCES Customer(customer_id), employee_id INT REFERENCES Employee(employee_id),
 request_date DATE NOT NULL, status_id INT REFERENCES Statuses(status_id),
 request_description NVARCHAR(MAX) NOT NULL)
 INSERT INTO Support_Request(customer_id, employee_id, request_date, status_id, request_description)
 VALUES (1, 1, '2024-12-31', 1, 'Пропали бонусы')
CREATE TABLE Promotion(
 promotion_id INT PRIMARY KEY IDENTITY, title NVARCHAR(50) NOT NULL,
 promotion_description NVARCHAR(MAX), discount_percentage TINYINT NOT NULL,
 startdate DATE NOT NULL, enddate DATE NOT NULL,
 is_active BIT NOT NULL, loyalty_id INT REFERENCES Loyalty(loyalty_id)
)
INSERT INTO Promotion(title, promotion_description, discount_percentage, startdate, enddate, is_active, loyalty_id)
VALUES ('Летние вкусы', 'Попробуйте свежайшие тропические пиццы с уникальными вкусами лета', 72, '2023-06-01', '2023-09-01', 0, 1)
CREATE TABLE Pizza_Promotion
( pizza_promotion_id INT PRIMARY KEY IDENTITY,
 pizza_id INT REFERENCES Pizza(pizza_id), promotion_id INT REFERENCES Promotion(promotion_id)
)
INSERT INTO Pizza_Promotion(pizza_id, promotion_id)
VALUES (1, 1,)
CREATE TABLE Suggestions
( suggestion_id INT PRIMARY KEY IDENTITY,
 customer_id INT REFERENCES Customer(customer_id), suggestion_text NVARCHAR(MAX) NOT NULL
)
INSERT INTO Suggestions(customer_id, suggestion_text)
VALUES (1, 'Расширить зону доставки на 3км')
CREATE TABLE Transport
( transport_id INT PRIMARY KEY IDENTITY,
 car_number NVARCHAR(12) NOT NULL, car_brand NVARCHAR(20) NOT NULL,
 registration_date DATE NOT NULL)
 INSERT INTO Transport(car_number, car_brand, registration_date)
 VALUES ('143kv12', 'URUS', '2008-03-22')
CREATE TABLE Delivery(
 delivery_id INT PRIMARY KEY IDENTITY, employee_id INT REFERENCES Employee(employee_id),
 delivery_date DATE NOT NULL, transport_id INT REFERENCES Transport(transport_id),
 order_id INT REFERENCES Orders(order_id))
 INSERT INTO Delivery(employee_id, delivery_date, transport_id, order_id)
 VALUES (1, '2024-12-27', 1, 1)
CREATE TABLE Additional_Options(
 additional_id INT PRIMARY KEY IDENTITY,
 pizza_id INT REFERENCES Pizza(pizza_id), ingredient_id INT REFERENCES Ingredient(ingredient_id),
 add_remove_option NVARCHAR(15) NOT NULL)
 INSERT INTO Additional_Options(pizza_id, ingredient_id, add_remove_option)
 VALUES (1, 1, 'Добавить огурцы')