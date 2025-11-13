from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import List
import sqlite3

app = FastAPI(title="MpepoKitchen POS - Product API")

DB = "products.db"

class ProductIn(BaseModel):
    name: str
    price: float

class ProductOut(ProductIn):
    id: int

def init_db():
    conn = sqlite3.connect(DB)
    conn.execute("""CREATE TABLE IF NOT EXISTS products (
                        id INTEGER PRIMARY KEY AUTOINCREMENT,
                        name TEXT NOT NULL,
                        price REAL NOT NULL
                    )""")
    conn.commit()
    conn.close()

@app.on_event("startup")
def startup():
    init_db()

def row_to_product(row):
    return {"id": row[0], "name": row[1], "price": row[2]}

@app.get("/products", response_model=List[ProductOut])
def list_products():
    conn = sqlite3.connect(DB)
    cur = conn.cursor()
    cur.execute("SELECT id, name, price FROM products")
    rows = cur.fetchall()
    conn.close()
    return [row_to_product(r) for r in rows]

@app.get("/products/{product_id}", response_model=ProductOut)
def get_product(product_id: int):
    conn = sqlite3.connect(DB)
    cur = conn.cursor()
    cur.execute("SELECT id, name, price FROM products WHERE id=?", (product_id,))
    row = cur.fetchone()
    conn.close()
    if not row:
        raise HTTPException(status_code=404, detail="Product not found")
    return row_to_product(row)

@app.post("/products", response_model=ProductOut, status_code=201)
def create_product(payload: ProductIn):
    conn = sqlite3.connect(DB)
    cur = conn.cursor()
    cur.execute("INSERT INTO products (name, price) VALUES (?, ?)", (payload.name, payload.price))
    conn.commit()
    pid = cur.lastrowid
    conn.close()
    return {"id": pid, "name": payload.name, "price": payload.price}

@app.put("/products/{product_id}", response_model=ProductOut)
def update_product(product_id: int, payload: ProductIn):
    conn = sqlite3.connect(DB)
    cur = conn.cursor()
    cur.execute("UPDATE products SET name=?, price=? WHERE id=?", (payload.name, payload.price, product_id))
    conn.commit()
    if cur.rowcount == 0:
        conn.close()
        raise HTTPException(status_code=404, detail="Product not found")
    conn.close()
    return {"id": product_id, "name": payload.name, "price": payload.price}

@app.delete("/products/{product_id}", status_code=204)
def delete_product(product_id: int):
    conn = sqlite3.connect(DB)
    cur = conn.cursor()
    cur.execute("DELETE FROM products WHERE id=?", (product_id,))
    conn.commit()
    if cur.rowcount == 0:
        conn.close()
        raise HTTPException(status_code=404, detail="Product not found")
    conn.close()
