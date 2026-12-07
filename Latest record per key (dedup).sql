-- Table: customer_updates(customer_id, email, updated_at, ingested_at), with duplicates and out-of-order arrivals.
-- Task: Return the current version of each customer. Break ties deterministically.


CREATE TABLE customer_updates (
    customer_id INT,
    email VARCHAR(100),
    updated_at DATETIME,
    ingested_at DATETIME
);

INSERT INTO customer_updates
(customer_id, email, updated_at, ingested_at)
VALUES

-- Customer 101: Normal updates
(101, 'old@gmail.com', '2026-01-01 10:00:00', '2026-01-01 10:05:00'),
(101, 'new@gmail.com', '2026-01-05 12:00:00', '2026-01-05 12:10:00'),

-- Customer 102: Out-of-order arrival
(102, 'latest@gmail.com', '2026-01-10 10:00:00', '2026-01-10 10:05:00'),
(102, 'older@gmail.com',  '2026-01-05 10:00:00', '2026-01-12 09:00:00'),

-- Customer 103: Duplicate records
(103, 'duplicate@gmail.com', '2026-01-08 11:00:00', '2026-01-08 11:05:00'),
(103, 'duplicate@gmail.com', '2026-01-08 11:00:00', '2026-01-08 11:10:00'),

-- Customer 104: Same updated_at, different emails
(104, 'first@gmail.com',  '2026-01-10 09:00:00', '2026-01-10 09:05:00'),
(104, 'second@gmail.com', '2026-01-10 09:00:00', '2026-01-10 09:10:00'),

-- Customer 105: Multiple updates arriving out of order
(105, 'v1@gmail.com', '2026-01-01 08:00:00', '2026-01-01 08:05:00'),
(105, 'v3@gmail.com', '2026-01-15 08:00:00', '2026-01-20 08:05:00'),
(105, 'v2@gmail.com', '2026-01-10 08:00:00', '2026-01-11 08:05:00');

with cte as(
select *,
row_number() over(PARTITION BY customer_id order by updated_at desc, ingested_at desc) as rn
from customer_updates)

select *  from cte where rn = 1;
