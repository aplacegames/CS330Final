USE stock_tracker; 

SELECT security_id, COUNT(*)
FROM daily_prices
GROUP BY security_id; 

SELECT securities.symbol, COUNT(*)
FROM securities
JOIN daily_prices ON securities.id = daily_prices.security_id
GROUP BY securities.symbol; 


SELECT securities.symbol, COUNT(*),
       MIN(daily_prices.trade_date),
       MAX(daily_prices.trade_date)
FROM securities
JOIN daily_prices ON securities.id = daily_prices.security_id
GROUP BY securities.symbol;

SELECT securities.symbol, 
        daily_prices.high, 
        daily_prices.trade_date
FROM securities
JOIN daily_prices ON securities.id = daily_prices.security_id
WHERE securities.symbol = 'AMD'
ORDER BY high DESC
LIMIT 5;



