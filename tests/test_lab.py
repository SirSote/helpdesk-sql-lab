#!/usr/bin/env python3
"""Rebuild the lab and check the planted findings."""

from __future__ import annotations

import sqlite3
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DB = ROOT / "lab.db"


def rebuild() -> sqlite3.Connection:
    if DB.exists():
        DB.unlink()
    conn = sqlite3.connect(DB)
    conn.executescript((ROOT / "data" / "schema.sql").read_text())
    conn.executescript((ROOT / "data" / "seed.sql").read_text())
    return conn


def fetch(conn: sqlite3.Connection, sql_file: str) -> list[tuple]:
    sql = (ROOT / "queries" / sql_file).read_text()
    return list(conn.execute(sql))


def main() -> int:
    conn = rebuild()
    failures: list[str] = []

    ticket_count = conn.execute("SELECT COUNT(*) FROM tickets").fetchone()[0]
    if ticket_count != 20:
        failures.append(f"expected 20 tickets, got {ticket_count}")

    statuses = {row[0]: row[1] for row in fetch(conn, "q01_status_counts.sql")}
    if statuses.get("(blank)") != 1:
        failures.append(f"blank status count should be 1, got {statuses}")

    close_before_open = fetch(conn, "q06_close_before_open.sql")
    if [row[0] for row in close_before_open] != [110]:
        failures.append(f"close-before-open should be ticket 110, got {close_before_open}")

    dupes = fetch(conn, "q07_duplicate_emails.sql")
    if len(dupes) != 1 or dupes[0][0] != "alex.rivera@example.test":
        failures.append(f"duplicate email check failed: {dupes}")

    missing = fetch(conn, "q08_missing_email.sql")
    if [row[0] for row in missing] != [8]:
        failures.append(f"missing email should be customer 8, got {missing}")

    sla = fetch(conn, "q10_sla_and_manager_action.sql")
    sla_ids = [row[0] for row in sla]
    for required in (103, 112, 116):
        if required not in sla_ids:
            failures.append(f"SLA miss list should include high ticket {required}, got {sla_ids}")

    conn.close()

    if failures:
        print("FAIL")
        for item in failures:
            print(f"- {item}")
        return 1

    print("PASS: planted findings are present and queryable")
    return 0


if __name__ == "__main__":
    sys.exit(main())
