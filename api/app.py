import os
import mysql.connector
from flask import Flask, jsonify 

app = Flask(__name__)

def get_connection ():
    return mysql.connector.connect(

        host ="localhost",
        user ="example_user",
        password = os.environ["DB_PASSWORD"],
        database = "stock_tracker",

        )

@app.route("/summary")
def securities():
    conn = get_connection()
    cur = conn.cursor(dictionary=True)
    cur.execute(""" SELECT securities.symbol, COUNT(*)
                    FROM securities
                    JOIN daily_prices ON securities.id = daily_prices.security_id
                    GROUP BY securities.symbol; 
                      """)
    rows = cur.fetchall()
    cur.close()
    conn.close()
                      

    return jsonify(rows)



@app.route("/prices/<symbol>")
def prices(symbol):
    conn = get_connection()
    cur = conn.cursor(dictionary=True)
    cur.execute(""" SELECT trade_date, open_price, high,low, close_price, volume
                    FROM daily_prices
                    JOIN securities ON securities.id = daily_prices.security_id
                    WHERE securities.symbol = %s
                    ORDER BY trade_date ASC;
                      """,(symbol,))
    rows = cur.fetchall()  
    for row in rows:
        row["trade_date"] = str(row["trade_date"])
        row["open_price"] = float(row["open_price"])
        row["high"] = float(row["high"])
        row["low"] = float(row["low"])
        row["close_price"] = float(row["close_price"])
        row["volume"] = int(row["volume"])
        
    cur.close()
    conn.close()
                      

    return jsonify(rows)


