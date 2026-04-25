create database mini_mart;
use mini_mart;

create table customers (
	cus_id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) not null,
    address varchar(255) not null,
    customer_type varchar(50) check (customer_type in ('Normal', 'VIP'))
);

create table products (
	pro_id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(100) not null,
    price decimal(10,2) check (price > 0),
    stock int default 0
);

create table orders (
	or_id int primary key auto_increment,
    cus_id int not null,
    order_date date,
    status varchar(20) check (status in ('completed', 'cancelled')),
    foreign key (cus_id) references customers(cus_id)
);

create table order_details (
	or_de_id int primary key auto_increment,
    or_id int not null,
    pro_id int not null,
    quantity int not null,
    total_price decimal(10,2) not null,
    foreign key (or_id) references Orders(or_id),
    foreign key (pro_id) references Products(pro_id),
    unique(or_id, pro_id)
);

insert into customers(full_name, phone, address, customer_type) 
values	('Nguyen Van A','0901111111','Ha Noi','VIP'),
		('Tran Thi B','0902222222','Hai Phong','Normal'),
		('Le Van C','0903333333','Da Nang','VIP'),
		('Pham Thi D','0904444444','Ha Noi','Normal'),
		('Hoang Van E','0905555555','HCM','Normal'),
		('Do Thi F','0906666666','Hue','Normal'),
		('Vu Van G','0907777777','Can Tho','Normal');
        
insert into products(product_name, category, price, stock) 
values ('Sua tuoi','Food',20000,50),
		('Banh mi','Food',10000,100),
		('Nuoc ngot','Food',15000,80),
		('Ao thun','Fashion',200000,30),
		('Quan jean','Fashion',400000,20),
		('Giay sneaker','Fashion',800000,0),
		('Noi com','Home',1200000,15),
		('Quat dien','Home',500000,25),
		('Ban hoc','Home',700000,10),
		('Den ban','Home',150000,40);
        
insert into orders(cus_id, order_date, status) 
values	(1,'2025-04-01','completed'),
		(2,'2025-04-02','completed'),
		(3,'2025-04-03','cancelled'),
		(1,'2025-04-04','completed'),
		(4,'2025-04-05','completed');
        
insert into order_details(or_id, pro_id, quantity, total_price) 
values	(1,1,2,40000),
		(1,2,3,30000),
		(2,3,2,30000),
		(2,4,1,200000),
		(3,5,1,400000),
		(3,6,1,800000),
		(4,1,1,20000),
		(4,7,1,1200000),
		(4,8,1,500000),
		(5,2,2,20000),
		(5,9,1,700000),
		(5,10,1,150000);
        
update  products
set stock = stock - 5
where pro_id = 1;


        select * from products;

