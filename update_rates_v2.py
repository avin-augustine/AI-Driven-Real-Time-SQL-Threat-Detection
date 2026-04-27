
import sqlite3
import os

db_paths = ['db.sqlite3', 'SQLWITHONLINESHOPING/db.sqlite3']
for db_path in db_paths:
    print(f"\nChecking {db_path}...")
    if os.path.exists(db_path):
        conn = sqlite3.connect(db_path)
        cursor = conn.cursor()
        cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
        tables = [t[0] for t in cursor.fetchall()]
        print("Tables:", tables)
        
        if 'shoeshop_adminproduct' in tables:
            print("Found shoeshop_adminproduct table!")
            cursor.execute("SELECT COUNT(*) FROM shoeshop_adminproduct")
            count = cursor.fetchone()[0]
            print(f"Products: {count}")
            
            cursor.execute("SELECT id, rate FROM shoeshop_adminproduct")
            all_products = cursor.fetchall()
            for p_id, p_rate in all_products:
                try:
                    r_val = int(p_rate)
                    if r_val <= 1000:
                        new_rate = str(r_val + 1000)
                        cursor.execute("UPDATE shoeshop_adminproduct SET rate = ? WHERE id = ?", (new_rate, p_id))
                        print(f"Updated product {p_id}: {p_rate} -> {new_rate}")
                except ValueError:
                    pass
            conn.commit()
        conn.close()
    else:
        print("Not found")
