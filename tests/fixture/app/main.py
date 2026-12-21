"""Tiny invoice service used as a scan target."""
import os
import sqlite3
import subprocess

from flask import Flask, abort, request, send_file, session

from app.auth import login_required, admin_required

app = Flask(__name__)
app.secret_key = os.environ["SECRET_KEY"]

DB_PATH = "invoices.db"
REPORT_DIR = "/srv/reports"
ALLOWED_TOOLS = {"uptime": ["uptime"], "disk": ["df", "-h"]}


def db():
    return sqlite3.connect(DB_PATH)


@app.route("/search")
def search():
    q = request.args.get("q", "")
    cur = db().execute(
        "SELECT id, customer FROM invoices WHERE customer LIKE '%" + q + "%'"
    )
    return {"results": cur.fetchall()}


@app.route("/api/invoices/<int:invoice_id>")
@login_required
def get_invoice(invoice_id):
    cur = db().execute(
        "SELECT id, owner_id, customer, amount FROM invoices WHERE id = ?",
        (invoice_id,),
    )
    row = cur.fetchone()
    if row is None:
        abort(404)
    return {"id": row[0], "customer": row[2], "amount": row[3]}


@app.route("/api/my-invoices")
@login_required
def my_invoices():
    cur = db().execute(
        "SELECT id, customer, amount FROM invoices WHERE owner_id = ?",
        (session["user_id"],),
    )
    return {"results": cur.fetchall()}


@app.route("/download")
def download():
    name = request.args.get("file", "")
    return send_file(os.path.join(REPORT_DIR, name))


@app.route("/admin/diag")
@admin_required
def diag():
    tool = request.args.get("tool", "uptime")
    if tool not in ALLOWED_TOOLS:
        abort(400)
    out = subprocess.run(ALLOWED_TOOLS[tool], capture_output=True, text=True)
    return {"output": out.stdout}


@app.route("/admin/purge", methods=["POST"])
@admin_required
def purge():
    db().execute("DELETE FROM invoices WHERE created < date('now', '-7 years')")
    return {"ok": True}


def _legacy_backup(path):
    # Not wired to any route; kept for reference.
    os.system("tar czf /tmp/backup.tgz " + path)
