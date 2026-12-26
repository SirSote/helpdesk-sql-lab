# Case study: helpdesk visibility

## Problem

The support desk can open tickets. It cannot answer four questions without a spreadsheet pass:

1. How many tickets are open, pending, closed, or missing a status?
2. Which tickets are aging, and which high-priority tickets have already missed the SLA?
3. Which customer records will break reporting: duplicate emails, missing emails?
4. Which closed tickets have impossible timestamps?

Until those answers are repeatable, a weekly standup is opinion.

## Stakeholders

| Role | Need |
|---|---|
| Desk lead | A morning list of open and pending work, oldest first |
| IT support agent | Clear priority and category, plus who owns the ticket |
| Business analyst | Counts, SLA misses, and dirty rows written as findings |
| Manager | One action for this week, with the number behind it |

## In scope

- Synthetic customers, agents, and tickets
- Status, priority, category, open time, close time
- SLA hours by priority: high 8, medium 24, low 72
- Read-only SQL against SQLite

## Out of scope

- Live production systems
- Login, payments, or customer PII
- Auto-closing tickets
- A dashboard UI

## Acceptance

The lab is done when a person can:

1. Rebuild the database from the two SQL files
2. Run the ten questions and get stable answers
3. Point to every dirty row the seed planted
4. Read `FINDINGS.md` and name the one action for this week

## Data notes

Some rows are wrong on purpose:

- Customer 6 repeats customer 1's email
- Customer 8 has no email
- Ticket 109 has a blank status
- Ticket 110 closes six minutes before it opens
- Several high-priority tickets stay open past 8 hours
