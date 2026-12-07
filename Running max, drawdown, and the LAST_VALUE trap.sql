-- Table: prices(ticker, trade_date, close)
-- Task: (a) Running peak and drawdown per ticker. (b) Max drawdown per ticker. (c) Show each row's last close of the month.
CREATE TABLE prices (
    ticker VARCHAR(10),
    trade_date DATE,
    close DECIMAL(10,2)
);

INSERT INTO prices VALUES
('AAPL', '2026-01-01', 100),
('AAPL', '2026-01-02', 110),
('AAPL', '2026-01-03', 105),
('AAPL', '2026-01-04', 120),
('AAPL', '2026-01-05', 90),
('AAPL', '2026-01-06', 100),
('AAPL', '2026-02-01', 95),
('AAPL', '2026-02-02', 115),
('AAPL', '2026-02-03', 105),
('MSFT', '2026-01-01', 200),
('MSFT', '2026-01-02', 220),
('MSFT', '2026-01-03', 210),
('MSFT', '2026-01-04', 230),
('MSFT', '2026-02-01', 190),
('MSFT', '2026-02-02', 200);


with cte as (
SELECT
trade_date,
close,
TICKER, max(close) over(partition by ticker order by trade_date) as running_max,
round(close/max(close) over(partition by ticker order by trade_date)-1,2) as drawdown
,
last_value(close) over(partition by ticker, date_format(trade_date, '%Y-%m') ) as last_value_of_month
FROM prices)

select *,
min(drawdown) over(partition by ticker) as max_drawdown
 from cte ; 
