
import sqlite3
import os

db_path = 'db.sqlite3'
if os.path.exists(db_path):
    conn = sqlite3.connect(db_path)
    cursor = conn.cursor()
    cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
    tables = cursor.fetchall()
    print("Tables:", [t[0] for t in tables])
    
    # Try to update rates in shoeshop_adminproduct
    try:
        # Check if shoeshop_adminproduct exists
        cursor.execute("SELECT COUNT(*) FROM shoeshop_adminproduct")
        count = cursor.fetchone()[0]
        print(f"Found {count} products in shoeshop_adminproduct")
        
        # In this project, 'rate' is stored as a CharField/string in the model
        # Let's see some values
        cursor.execute("SELECT id, rate FROM shoeshop_adminproduct LIMIT 5")
        rows = cursor.fetchall()
        print("Sample rates before:", rows)
        
        # Update rates < 1000 to be 1100 (or some value > 1000)
        # Since it's a string, we need to be careful with comparison
        # We'll fetch all, convert to int, and update if needed
        cursor.execute("SELECT id, rate FROM shoeshop_adminproduct")
        all_products = cursor.fetchall()
        for p_id, p_rate in all_products:
            try:
                r_val = int(p_rate)
                if r_val <= 1000:
                    new_rate = str(r_val + 1000) # Simple way to make it > 1000
                    cursor.execute("UPDATE shoeshop_adminproduct SET rate = ? WHERE id = ?", (new_rate, p_id))
                    print(f"Updated product {p_id}: {p_rate} -> {new_rate}")
            except ValueError:
                print(f"Could not convert rate '{p_rate}' to int for product {p_id}")
        
        conn.commit()
    except sqlite3.OperationalError as e:
        print("Error:", e)
    
    conn.close()
else:
    print("db.sqlite3 not found")
