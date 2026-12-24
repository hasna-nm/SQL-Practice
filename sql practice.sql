use hasna;
select *from practice;
select *from practice order by Quantity desc;
select product,sum(quantity) from practice group by product;
select category,sum(TotalAmount) from practice group by category;
select product,sum(TotalAmount) from practice group by product order by sum(TotalAmount) desc;
select category,sum(TotalAmount) from practice group by category order by sum(TotalAmount) desc;
