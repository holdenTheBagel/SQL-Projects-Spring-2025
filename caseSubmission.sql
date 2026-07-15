create schema caseSubmission;
use caseSubmission;

create table customer(
c_id integer not null primary key,
fname varchar(255) not null,
lname varchar(255) not null,
phone char(10),
email varchar(255) not null
);

create table employee(
e_id integer not null primary key,
fname varchar(255) not null,
lname varchar(255) not null
);

create table product(
p_id integer not null primary key,
prodName varchar(255) not null,
price decimal(5,2) not null,
aisle char(2),
department varchar(255),
QOH integer not null
);

create table rewards(
rewardsNum integer not null primary key,
c_id integer not null,
foreign key(c_id) references customer(c_id),
points integer not null default 0
);

create table sale(
sale_id integer not null primary key,
c_id integer not null,
p_id integer not null,
e_id integer not null,
saleDate datetime not null,
quantity integer not null,
foreign key(c_id) references customer(c_id),
foreign key(p_id) references product(p_id),
foreign key(e_id) references employee(e_id)
);

alter table sale drop primary key;
alter table sale add primary key(sale_id, p_id);

# Question 1
insert into customer(c_id, fname, lname, phone, email) values(1000, "Aaron", "Aaronson","5551231234", "aaron.aaronson@email.internet");
insert into rewards(rewardsNum, c_id) values(1, 1000);

# Question 2
insert into customer(c_id, fname, lname, email) values(2000, "Bob", "Bert", "bob.bert@email.internet");

# Question 3
insert into customer(c_id, fname, lname, email) values(3000, "Christa", "Candy", "c.candy@email.internet");
insert into rewards(rewardsNum, c_id, points) values(2, 3000, 100);

# Question 4
insert into employee(e_id, fname, lname) values(111, "Dolores", "Dot");

# Question 5
insert into employee(e_id, fname, lname) values(222, "Ernest", "Engles");

# Question 6
insert into employee(e_id, fname, lname) values(333, "Fran", "Foxtrot");

# Question 7
insert into product(p_id, prodName, price, department, QOH) values(1, "Crunchy Crunch", 3.99, "Breakfast", 10);

# Question 8
insert into product(p_id, prodName, price, QOH) values(2, "Lemon Aid", 4.49, 7);

# Question 9
insert into product(p_id, prodName, price, aisle, QOH) values(3, "Xtreme Shampoo", 5.99, "A2", 10); 

# Question 10
insert into product(p_id, prodName, price, QOH) values(4, "Chips-o-rama", 9.99, 7);

# Question 11
insert into sale(sale_id, c_id, p_id, e_id, saleDate, quantity) values(1, 1000, 3, 111, "2023-10-11", 1);
update rewards set points=3 where c_id=1000;
update product set QOH = QOH-1 where p_id=3;

# Question 12
insert into sale(sale_id, c_id, p_id, e_id, saleDate, quantity) values(2, 2000, 3, 111, "2023-11-12", 1),
(2, 2000, 4, 111, "2023-11-12", 1);
update product set QOH = QOH-1 where p_id=3;
update product set QOH = QOH-1 where p_id=4;

# Question 13
insert into sale(sale_id, c_id, p_id, e_id, saleDate, quantity) values(3, 3000, 2, 222, "2023-11-15", 1),
(3, 3000, 1, 222, "2023-11-15", 2),
(3, 3000, 4, 222, "2023-11-15", 3);
update rewards set points = points+13 where rewardsNum = 2;
update product set QOH = QOH-1 where p_id=2;
update product set QOH = QOH-2 where p_id=1;
update product set QOH = QOH-3 where p_id=4;

# Question 14
insert into sale(sale_id, c_id, p_id, e_id, saleDate, quantity) values(4, 1000, 1, 222, "2023-11-15", 3),
(4, 1000, 3, 222, "2023-11-15", 1);
update rewards set points = points+5 where c_id=1000;
update product set QOH = QOH-3 where p_id=1;
update product set QOH = QOH-1 where p_id=3;

# Question 15
insert into sale(sale_id, c_id, p_id, e_id, saleDate, quantity) values(5, 2000, 2, 111, "2023-12-16", 2),
(5, 2000, 1, 111, "2023-12-16", 1);
update product set QOH = QOH-2 where p_id=2;
update product set QOH = QOH-1 where p_id=1;

# Question 16
delete from sale where p_id=3 and c_id=2000;

# Question 17
update rewards set points = points-1 where c_id=3000;
update sale set quantity = 2 where p_id=4 and saleDate="2023-11-15";
update product set QOH = QOH+1 where p_id=4;

# Question 18
update product set aisle="B5" where p_id=2;
update product set department="Drinks" where p_id=2;

# Question 19
delete from employee where e_id=333;

# Question 20
update product set prodName="Ultra Xtreme Shampoo" where p_id=3;

select * from product where QOH <= 5;

select p_id, sum(quantity) as totalSold from sale
group by p_id order by totalSold desc limit 1;

select employee.e_id, employee.fname, employee.lname, SUM(sale.quantity * product.price) as totalSales
from sale
join employee on sale.e_id = employee.e_id
join product on sale.p_id = product.p_id
group by employee.e_id, employee.fname, employee.lname
order by totalSales desc limit 1;

select customer.c_id, customer.fname, customer.lname, SUM(sale.quantity * product.price) as total
from sale
join customer on sale.c_id = customer.c_id
join product on sale.p_id = product.p_id
group by customer.c_id, customer.fname, customer.lname
order by total desc limit 1;

select SUM(sale.quantity * product.price) as novemberSales
from sale
join product on sale.p_id = product.p_id
where month(sale.saleDate) = 11;

select distinct product.prodName
from sale
join customer on sale.c_id = customer.c_id
join product on sale.p_id = product.p_id
where customer.fname = 'Aaron' and customer.lname = 'Aaronson';