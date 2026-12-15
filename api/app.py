import os
import psycopg
from flask import Flask, jsonify

app = Flask(__name__)

def connexion():
    return psycopg.connect(
        host="db",
        dbname=os.environ["DB_NAME"],
        user=os.environ["POSTGRES_USER"],
        password=os.environ["POSTGRES_PASSWORD"],
    )

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/machines")
def machines():
    with connexion() as conn:
        lignes = conn.execute(
            "SELECT id, nom, ram_mo FROM machines ORDER BY id"
        ).fetchall()
    return jsonify([{"id": i, "nom": n, "ram_mo": r} for i, n, r in lignes])
