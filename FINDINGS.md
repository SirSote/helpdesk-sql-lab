# Findings

Lab clock: 2026-06-26 09:00. All rows are synthetic.

## Queue

20 tickets:

- 11 closed
- 5 open
- 3 pending
- 1 blank status (ticket 109)

Nine tickets still need a human: the open and pending rows, plus the blank-status row. Oldest unfinished work is ticket 103, high-priority access, opened 2026-06-03 08:45, owned by Indigo Shah.

## Time to close

Average hours-to-close is **20.42** across 10 tickets. Ticket 110 is left out of that average because it closed six minutes before it opened.

Caveat: 20 hours is a desk-wide average. High-priority SLA is 8 hours, so the average hides the late high tickets.

## Data quality

| Check | Result |
|---|---|
| Close before open | Ticket 110 |
| Duplicate email | `alex.rivera@example.test` on customers 1 and 6 |
| Missing email | Customer 8, Gray Sato |
| Blank status | Ticket 109 |

These four rows will break any report that trusts status, email, or duration.

## High priority by category

- access: 2
- billing: 2
- hardware: 1

## SLA misses still sitting on the desk

Eight unfinished tickets are already past SLA at the lab clock. The high-priority ones:

- 103, access, 552 hours open, Indigo Shah
- 112, billing, 233 hours open, Kai Bennett
- 116, hardware, 73.5 hours open, Jules Romero

## Action this week

Pull tickets **103, 112, and 116** first. They are high priority, still unfinished, and far past the 8-hour SLA. While those are moving, fix the four dirty rows so next week's counts can be trusted.

Ticket 118 is pending and low priority. It is not on the SLA miss list yet. Leave it behind the three high tickets.
