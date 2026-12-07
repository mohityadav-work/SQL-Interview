-- Table: events(user_id, event_date)
--  Task: For every date, the count of distinct users active in the trailing 30 days (MAU, rolling).
events
CREATE TABLE events (
    user_id INT,
    event_date DATE
);

INSERT INTO events VALUES
(101, '2026-01-01'),
(102, '2026-01-01'),
(101, '2026-01-05'),
(103, '2026-01-10'),
(104, '2026-01-15'),
(102, '2026-01-20'),
(105, '2026-01-25'),
(101, '2026-01-30'),
(106, '2026-01-31'),
(103, '2026-02-01'),
(107, '2026-02-05'),
(102, '2026-02-10'),
(108, '2026-02-15');




with cte as (
select distinct * from events a)

select
a.event_date, 
count(distinct b.user_id) as rolling_30d_active_users
from cte  a
join cte b on b.event_date between  a.event_date - interval 29 day and a.event_date 
group by a.event_date;