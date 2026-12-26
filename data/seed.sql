-- Synthetic sample rows. Dirty rows are marked in comments.

INSERT INTO sla_targets (priority, hours) VALUES
    ('high', 8),
    ('medium', 24),
    ('low', 72);

INSERT INTO customers (customer_id, full_name, email, city, signup_date) VALUES
    (1, 'Alex Rivera',     'alex.rivera@example.test',     'Mesa',     '2025-11-02'),
    (2, 'Blair Chen',      'blair.chen@example.test',      'Tempe',    '2025-12-14'),
    (3, 'Casey Nguyen',    'casey.nguyen@example.test',    'Phoenix',  '2026-01-08'),
    (4, 'Drew Patel',      'drew.patel@example.test',      'Chandler', '2026-02-19'),
    (5, 'Eden Brooks',     'eden.brooks@example.test',     'Mesa',     '2026-03-01'),
    (6, 'Alex Rivera',     'alex.rivera@example.test',     'Mesa',     '2026-03-22'), -- duplicate email
    (7, 'Finley Okonkwo',  'finley.okonkwo@example.test',  'Glendale', '2026-04-11'),
    (8, 'Gray Sato',       NULL,                           'Tempe',    '2026-05-03'), -- missing email
    (9, 'Harper Diaz',     'harper.diaz@example.test',     'Phoenix',  '2026-05-20'),
    (10,'Indigo Walsh',    'indigo.walsh@example.test',    'Mesa',     '2026-06-01');

INSERT INTO agents (agent_id, full_name, team) VALUES
    (1, 'Harper Quinn', 'intake'),
    (2, 'Indigo Shah',  'intake'),
    (3, 'Jules Romero', 'resolve'),
    (4, 'Kai Bennett',  'resolve');

INSERT INTO tickets (
    ticket_id, customer_id, agent_id, status, priority, category, opened_at, closed_at
) VALUES
    (101, 1,  1, 'closed',  'low',    'access',   '2026-06-01 09:10:00', '2026-06-01 11:40:00'),
    (102, 2,  1, 'closed',  'medium', 'billing',  '2026-06-02 10:00:00', '2026-06-03 15:20:00'),
    (103, 3,  2, 'open',    'high',   'access',   '2026-06-03 08:45:00', NULL),
    (104, 4,  3, 'closed',  'low',    'hardware', '2026-06-04 13:15:00', '2026-06-06 09:00:00'),
    (105, 5,  2, 'pending', 'medium', 'billing',  '2026-06-05 16:30:00', NULL),
    (106, 1,  3, 'closed',  'high',   'access',   '2026-06-08 07:50:00', '2026-06-08 18:05:00'),
    (107, 6,  4, 'closed',  'low',    'other',    '2026-06-09 12:00:00', '2026-06-10 12:10:00'),
    (108, 7,  4, 'open',    'medium', 'hardware', '2026-06-10 09:25:00', NULL),
    (109, 8,  1, NULL,      'low',    'billing',  '2026-06-11 14:00:00', NULL), -- blank status
    (110, 2,  3, 'closed',  'medium', 'access',   '2026-06-12 11:11:00', '2026-06-12 11:05:00'), -- close before open
    (111, 3,  2, 'closed',  'low',    'other',    '2026-06-15 10:40:00', '2026-06-16 10:40:00'),
    (112, 4,  4, 'pending', 'high',   'billing',  '2026-06-16 15:55:00', NULL),
    (113, 5,  1, 'closed',  'medium', 'hardware', '2026-06-18 08:05:00', '2026-06-19 17:30:00'),
    (114, 7,  3, 'open',    'low',    'access',   '2026-06-20 13:45:00', NULL),
    (115, 8,  2, 'closed',  'high',   'billing',  '2026-06-22 09:00:00', '2026-06-22 12:15:00'),
    (116, 9,  3, 'open',    'high',   'hardware', '2026-06-23 07:30:00', NULL),
    (117, 10, 4, 'closed',  'medium', 'access',   '2026-06-23 10:00:00', '2026-06-23 16:10:00'),
    (118, 9,  1, 'pending', 'low',    'billing',  '2026-06-24 09:15:00', NULL),
    (119, 10, 2, 'closed',  'low',    'hardware', '2026-06-24 11:00:00', '2026-06-25 14:20:00'),
    (120, 4,  3, 'open',    'medium', 'billing',  '2026-06-25 08:40:00', NULL);
