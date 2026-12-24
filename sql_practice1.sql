use hasna;
show tables;
create table products(product_id int primary key,product_name varchar(50),category varchar(50),unit_price int);
show tables;
drop table orders0;
create table orders0(order_id int primary key,customer_name varchar(50),city varchar(50),order_date date,product_id int,quantity int,payment_method
 varchar(20),order_status varchar(50),foreign key (product_id) references products(product_id));
select *from products;
select *from orders0;
select city,count(order_id) from orders0 group by city;
select orders0.order_id,orders0.customer_name,products.product_name,products.category,orders0.quantity,orders0.order_date from products inner join orders0 on products.product_id=orders0.product_id;
select products.product_name,products.product_id,count(orders0.product_id)as order_count from products left join orders0 on products.product_id=orders0.product_id  group by products.product_id,products.product_name;
SELECT order_id,customer_name,quantity,
    CASE
        WHEN quantity=1 THEN 'Small'
        WHEN quantity<=3 THEN 'Medium'
        WHEN quantity>3 THEN 'Large'
    END AS `Quantity Group`
FROM orders0;
SELECT
    order_id,
    customer_name,
    order_status,
    CASE
        WHEN order_status='Delivered' THEN 'Completed'
        WHEN order_status='Shipped' THEN 'In Transit'
        WHEN order_status='Pending' THEN 'Waiting'
        WHEN order_status='Cancelled' THEN 'Not Processed'
    END AS `Order Progress`
FROM orders0;









