-- Table: sales(order_date, category, product_id, amount)
-- Task: For each month, return the top 3 products per category by revenue. Include all products tied for 3rd.

CREATE TABLE sales (
    order_date DATE,
    category VARCHAR(50),
    product_id INT,
    amount DECIMAL(12,2)
);

INSERT INTO sales (order_date, category, product_id, amount)
VALUES

-- January: Electronics
('2026-01-05', 'Electronics', 101, 5000),
('2026-01-12', 'Electronics', 101, 3000),
('2026-01-08', 'Electronics', 102, 7000),
('2026-01-15', 'Electronics', 103, 6000),
('2026-01-20', 'Electronics', 104, 4000),
('2026-01-25', 'Electronics', 105, 4000),
('2026-01-28', 'Electronics', 106, 2000),

-- January: Furniture
('2026-01-03', 'Furniture', 201, 10000),
('2026-01-10', 'Furniture', 202, 8000),
('2026-01-15', 'Furniture', 203, 6000),
('2026-01-20', 'Furniture', 204, 6000),
('2026-01-25', 'Furniture', 205, 3000),

-- February: Electronics
('2026-02-04', 'Electronics', 101, 4000),
('2026-02-10', 'Electronics', 102, 9000),
('2026-02-15', 'Electronics', 103, 7000),
('2026-02-20', 'Electronics', 104, 5000),
('2026-02-25', 'Electronics', 105, 5000),
('2026-02-28', 'Electronics', 106, 2000),

-- February: Furniture
('2026-02-05', 'Furniture', 201, 12000),
('2026-02-10', 'Furniture', 202, 10000),
('2026-02-15', 'Furniture', 203, 8000),
('2026-02-20', 'Furniture', 204, 4000),
('2026-02-25', 'Furniture', 205, 2000);

with cte as (
select 
date_format(order_date, '%Y-%m') as month,
category,
product_id,
sum(amount) as revenue

from sales
group by 1,2,3 )


, ranked as (
select
*,
dense_rank() over(partition by month, category order by revenue desc) as rnk
from cte)

select
month,category, product_id, revenue, rnk
from ranked
where rnk <=3 ; 