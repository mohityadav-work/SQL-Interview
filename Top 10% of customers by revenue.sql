-- Table: cust_revenue(customer_id, revenue)
-- Task: Flag customers in the top 10% and explain NTILE vs CUME_DIST vs PERCENT_RANK

CREATE TABLE cust_revenue (
    customer_id INT PRIMARY KEY,
    revenue DECIMAL(12,2)
);

INSERT INTO cust_revenue (customer_id, revenue)
VALUES
(101, 12000),
(102, 15000),
(103, 18000),
(104, 20000),
(105, 22000),
(106, 25000),
(107, 28000),
(108, 30000),
(109, 32000),
(110, 35000),
(111, 38000),
(112, 40000),
(113, 42000),
(114, 45000),
(115, 48000),
(116, 50000),
(117, 55000),
(118, 60000),
(119, 75000),
(120, 100000);

--m1

SELECT customer_id, revenue
FROM (
  SELECT *,
         CUME_DIST()    OVER (ORDER BY revenue DESC) AS cd,
         PERCENT_RANK() OVER (ORDER BY revenue DESC) AS pr,
         NTILE(10)      OVER (ORDER BY revenue DESC) AS decile
  FROM cust_revenue) t
WHERE pr <= 0.1;