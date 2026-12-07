-- Table: sales(product_id, amount)
-- Task: Find the smallest set of products that make up 80% of revenue.

drop table if exists sales;

CREATE TABLE sales (
    product_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO sales VALUES
(101, 5000),
(102, 4000),
(103, 3000),
(104, 2500),
(105, 2000),
(106, 1500),
(107, 1000),
(108, 700),
(109, 500),
(110, 300);

with cte as (
select 

product_id,
amount,
sum(amount) over(order by amount desc )as cumulative_revenue,

sum(amount) over() as total_revenue
from sales
)

select * , 
cumulative_revenue/total_revenue as cumulative_percentage
from cte where (cumulative_revenue-amount)/total_revenue < 0.8
