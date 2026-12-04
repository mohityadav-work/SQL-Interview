-- Table: payments(payment_id, customer_id, paid_date, amount). Several payments can fall on the same date.
-- Task: Running total per customer ordered by date. Then reset every calendar month.

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    customer_id INT,
    paid_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO payments
(payment_id, customer_id, paid_date, amount)
VALUES

-- Customer 101: January
(1, 101, '2026-01-01', 1000),
(2, 101, '2026-01-02', 2000),
(3, 101, '2026-01-02', 1500),
(4, 101, '2026-01-05', 3000),
(5, 101, '2026-01-10', 2500),

-- Customer 101: February
(6, 101, '2026-02-01', 4000),
(7, 101, '2026-02-02', 1000),
(8, 101, '2026-02-02', 2000),
(9, 101, '2026-02-05', 3000),

-- Customer 102: January
(10, 102, '2026-01-01', 500),
(11, 102, '2026-01-03', 1000),
(12, 102, '2026-01-03', 1500),
(13, 102, '2026-01-07', 2000),

-- Customer 102: February
(14, 102, '2026-02-01', 3000),
(15, 102, '2026-02-03', 2000);


select
*,
sum(amount) over(partition by customer_id order by paid_date rows between unbounded preceding and current row) as running_total
from payments;
