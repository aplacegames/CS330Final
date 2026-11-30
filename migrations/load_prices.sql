SET GLOBAL local_infile = 1;
USE stock_tracker; 
LOAD DATA LOCAL INFILE '/home/srrob900/Olympic College/CS330/Final project/AMD2.csv'
INTO TABLE daily_prices
FIELDS TERMINATED BY ','
IGNORE 1 LINES
(trade_date, open_price, high, low, close_price, volume)
SET security_id = 1;

LOAD DATA LOCAL INFILE '/home/srrob900/Olympic College/CS330/Final project/INTC2.csv'
INTO TABLE daily_prices
FIELDS TERMINATED BY ','
IGNORE 1 LINES
(trade_date, open_price, high, low, close_price, volume)
SET security_id = 2;

LOAD DATA LOCAL INFILE '/home/srrob900/Olympic College/CS330/Final project/IBM2.csv'
INTO TABLE daily_prices
FIELDS TERMINATED BY ','
IGNORE 1 LINES
(trade_date, open_price, high, low, close_price, volume)
SET security_id = 3;