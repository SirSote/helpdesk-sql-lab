-- Synthetic helpdesk lab. No real people, no employer systems.

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS tickets;
DROP TABLE IF EXISTS sla_targets;
DROP TABLE IF EXISTS agents;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    full_name     TEXT NOT NULL,
    email         TEXT,
    city          TEXT,
    signup_date   TEXT NOT NULL
);

CREATE TABLE agents (
    agent_id      INTEGER PRIMARY KEY,
    full_name     TEXT NOT NULL,
    team          TEXT NOT NULL
);

CREATE TABLE sla_targets (
    priority      TEXT PRIMARY KEY,
    hours         INTEGER NOT NULL
);

CREATE TABLE tickets (
    ticket_id     INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL REFERENCES customers (customer_id),
    agent_id      INTEGER NOT NULL REFERENCES agents (agent_id),
    status        TEXT,
    priority      TEXT NOT NULL,
    category      TEXT NOT NULL,
    opened_at     TEXT NOT NULL,
    closed_at     TEXT
);
