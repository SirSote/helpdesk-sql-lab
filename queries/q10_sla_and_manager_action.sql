-- Open, pending, or blank-status tickets that have already passed SLA
-- as of the lab clock: 2026-06-26 09:00:00.
SELECT
    t.ticket_id,
    COALESCE(t.status, '(blank)') AS status,
    t.priority,
    t.category,
    t.opened_at,
    s.hours AS sla_hours,
    ROUND((julianday('2026-06-26 09:00:00') - julianday(t.opened_at)) * 24, 2) AS hours_open,
    a.full_name AS agent
FROM tickets t
JOIN sla_targets s ON s.priority = t.priority
JOIN agents a ON a.agent_id = t.agent_id
WHERE (t.status IN ('open', 'pending') OR t.status IS NULL)
  AND ((julianday('2026-06-26 09:00:00') - julianday(t.opened_at)) * 24) > s.hours
ORDER BY hours_open DESC, t.ticket_id;
