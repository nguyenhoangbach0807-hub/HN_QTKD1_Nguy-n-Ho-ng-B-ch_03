Câu1
create database SalesDB;
use SalesDB;
create table Customers(
customer_id int auto_increment primary key,
customer_name varchar(100) not null,
email varchar(100) unique not null,
phone varchar(15),
address varchar(225)
);
create table Products(
product_id int auto_increment primary key,
product_name varchar(100) not null,
price decimal(10,2) not null,
category varchar(50)
);
create table Orders(
order_id int auto_increment primary key,
customer_id int,
product_id int,
quantity int not null,
order_date date ,
foreign key (customer_id) references Customers,
foreign key (product_id) references Products
);

Câu2
insert into Customers (customer_name, email, phone, address)
values 
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'TP HCM'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Thanh Hoa'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Nghe An');
insert into Products (product_name, price, category)
values 
('Laptop Dell XPS', 25000000, 'Dien Tu'),
('iPhone 15 Pro', 30000000, 'Dien Tu'),
('Ao Thun Nam', 200000, 'Thoi Trang'),
('Giay The Thao', 1500000, 'Thoi Trang'),
('Tu Lanh Samsung', 12000000, 'Dien Lanh'),
('May Giat LG', 9000000, 'Dien Lanh'),
('Ban Phim Co', 1500000, 'Phu Kien'),
('Chuot Khong Day', 500000, 'Phu Kien'),
('Noi Com Dien', 800000, 'Gia Dung'),
('Tai Nghe Bluetooth', 2500000, 'Phu Kien');
insert into Orders (customer_id, product_id, quantity, order_date)
values 
(1, 1, 1, '2024-01-10'),
(2, 2, 1, '2024-01-11'),
(3, 3, 5, '2024-01-12'),
(4, 4, 2, '2024-01-13'),
(5, 5, 1, '2024-01-14'),
(6, 6, 1, '2024-01-15'),
(7, 7, 3, '2024-01-16'),
(8, 8, 10, '2024-01-17'),
(9, 9, 2, '2024-01-18'),
(10, 10, 4, '2024-01-19');

Câu3 
update Products
set price = 32000000
where product_name = 'iPhone 15 Pro';
update Orders
set quantity = 2
where customer_id = 1

Câu4
delete from orders
where quantity = 10;
delete from products
where product_name = 'Chuot Khong Day';

Câu5
select*from Customers
where address = 'TP HCM';
select*from products
where category = 'Dien Tu';
select*from Products
where price > '10.000.000';
select*from customers
where customer_name like '%dung%';
select*from Orders
order by order_date DESC
Limit 5;

Câu7
select address 
from Customers
Group by address
having COUNT(distinct customer_id > 2);
select category as category, Count(*) as Số_Lượng
from Products
Group by category;
select address as address, Count(*) as Số_Lượng_Khách_Hàng
from Customers
Group by address;

Câu8
select product_name, price
from Products 
Order by price DESC ;

Câu6
select customer_name as customer_name, COUNT(quantity*price) AS TotalAmount 
from Customers
Group by customer_name 




