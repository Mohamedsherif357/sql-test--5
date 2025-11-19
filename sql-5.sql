create schema amazon ;
use amazon;


create table customer (
customerid int primary key,
customerName varchar(100),
phonenumber varchar(100)
);

create table  orders (
orderid int primary key,
ordername varchar(100),
customerid int,
foreign key (customerid)references customer(customerid));




insert into customer(customerid,customername,phonenumber)
values(1,'shiva',768879879899),
(2,'sherif',7669979899),
(3,'arun',768779879899),
(4,'nelson',90948879899),
(5,'meegi',797879899);

insert into orders(orderid,ordername,customerid)
values(301,'laptop',1),
(302,'laptop',2),
(303,'laptop',1),
(304,'laptop',3),
(305,'laptop',4);

select c.customername,
o.ordername
from customer as c
inner join
orders as o on c.customerid=o.customerid;



select c.customername,
o.ordername
from customer as c
left join
orders as o on c.customerid=o.customerid;

select*from customer;
select*from orders




