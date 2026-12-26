#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
DB="$ROOT/lab.db"

rm -f "$DB"
sqlite3 "$DB" < "$ROOT/data/schema.sql"
sqlite3 "$DB" < "$ROOT/data/seed.sql"

echo "Helpdesk SQL lab rebuilt: $DB"
echo

for query in "$ROOT"/queries/q*.sql; do
  echo "===== $(basename "$query") ====="
  sqlite3 -header -column "$DB" < "$query"
  echo
done

python3 "$ROOT/tests/test_lab.py"
