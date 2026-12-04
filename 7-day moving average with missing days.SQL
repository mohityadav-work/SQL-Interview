-- Table: daily_sales(sale_date, revenue). Some dates are absent (no sales).
--  Task: 7-calendar-day moving average, output only when a full 7-day window exists. Missing days count as 0.

 CREATE TABLE daily_sales (
   sale_date DATE PRIMARY KEY,
    revenue DECIMAL(12,2)
);  

INSERT INTO daily_sales (sale_date, revenue)
VALUES
('2026-01-01', 100),
('2026-01-02', 200),
('2026-01-03', 300),
-- January 04 missing
('2026-01-05', 500),
('2026-01-06', 600),
-- January 07 missing
('2026-01-08', 800),
('2026-01-09', 900),
('2026-01-10', 1000),
('2026-01-11', 1100),
-- January 12 missing
('2026-01-13', 1300),
('2026-01-14', 1400);


select * from daily_sales;


with recursive all_days as(SELECT
min(sale_date) as sale_date

FROM daily_sales
union all

select sale_date + interval 1 day
from all_days   where sale_date < (select max(sale_date) from daily_sales)

)

, avgg as (
SELECT
a.sale_date,
AVG(ifnull(d.revenue, 0)) over(order by a.sale_date range between interval 6 day preceding and current row) as moving_avg_7d
FROM DAILY_SALES d right join all_days a on d.sale_date = a.sale_date
)

select * from avgg
 where 
sale_date >= (select min(sale_date)+ interval 6 day from daily_sales);