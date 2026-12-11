-- Table: status_log(entity_id, status, ts). Statuses repeat across consecutive rows.
-- Task: (a) Keep only rows where status changed. (b) Convert to (status, valid_from, valid_to) intervals.

CREATE TABLE status_log (
    entity_id INT,
    status VARCHAR(30),
    ts DATETIME
);

INSERT INTO status_log VALUES
(101, 'NEW',        '2026-01-01 09:00:00'),
(101, 'NEW',        '2026-01-02 10:00:00'),
(101, 'PROCESSING', '2026-01-03 11:00:00'),
(101, 'PROCESSING', '2026-01-04 12:00:00'),
(101, 'SHIPPED',    '2026-01-05 13:00:00'),
(101, 'SHIPPED',    '2026-01-06 14:00:00'),
(101, 'DELIVERED',  '2026-01-07 15:00:00'),

(102, 'NEW',        '2026-01-01 08:00:00'),
(102, 'CANCELLED', '2026-01-04 09:00:00'),
(102, 'CANCELLED', '2026-01-05 10:00:00');

WITH CTE AS (
 SELECT
        entity_id,
        status,
        ts,
        LAG(status) OVER (
            PARTITION BY entity_id
            ORDER BY ts
        ) AS prev_status
    FROM status_log )

, cte2 as(
select *,
lead(ts) over(partition by entity_id order by ts) as valid_to

 from cte
where status != prev_status or prev_status is null
)

select entity_id, status, ts as valid_from, valid_to
from cte2
