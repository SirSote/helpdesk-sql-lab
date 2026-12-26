# Helpdesk SQL Lab

A small IT support desk, built as a business-analysis lab. The data is synthetic. The questions are the ones a junior BA or IT analyst actually gets asked: what is open, what is late, what is dirty, and what a manager should do this week.

This repo is a working lab, not a claim of production ticket volume.

## What this shows

- Requirements written as questions a desk lead can answer
- SQL that joins customers, agents, and tickets
- Data-quality checks: blank status, duplicate email, missing email, close-before-open
- A short findings memo a manager can read without opening a query tool

## Stack

- SQLite 3 (no Docker, no server)
- Python 3 standard library for the test runner

## Run it

```bash
./run.sh
```

That rebuilds `lab.db`, prints every query result, and runs the checks.

Manual path:

```bash
sqlite3 lab.db < data/schema.sql
sqlite3 lab.db < data/seed.sql
sqlite3 -header -column lab.db < queries/q01_status_counts.sql
python3 tests/test_lab.py
```

## Map

| Path | What it is |
|---|---|
| [CASE-STUDY.md](CASE-STUDY.md) | Problem, stakeholders, scope, acceptance |
| [FINDINGS.md](FINDINGS.md) | What the queries returned and the next step |
| `data/schema.sql` | Tables and keys |
| `data/seed.sql` | Synthetic rows, some dirty on purpose |
| `queries/` | One question per file |
| `tests/test_lab.py` | Row-count and finding checks |

## Rules for this lab

- No real customer names, emails, or employer systems
- A blank or broken row stays in the result until a query proves it
- Every finding names the next action, not just the number
