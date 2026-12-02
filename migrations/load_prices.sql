SET GLOBAL local_infile = 1;
USE stock_tracker; 
LOAD DATA LOCAL INFILE '/CS330Final/data/AMD2.csv'
INTO TABLE daily_prices
FIELDS TERMINATED BY ','
IGNORE 1 LINES
(trade_date, open_price, high, low, close_price, volume)
SET security_id = 1;

LOAD DATA LOCAL INFILE '/CS330Final/data//INTC2.csv'
INTO TABLE daily_prices
FIELDS TERMINATED BY ','
IGNORE 1 LINES
(trade_date, open_price, high, low, close_price, volume)
SET security_id = 2;

LOAD DATA LOCAL INFILE '/CS330Final/data//IBM2.csv'
INTO TABLE daily_prices
FIELDS TERMINATED BY ','
IGNORE 1 LINES
(trade_date, open_price, high, low, close_price, volume)
SET security_id = 3;
