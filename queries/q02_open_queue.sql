-- Which tickets are still open or pending, oldest first?
SELECT
    t.ticket_id,
    t.status,
    t.priority,
    t.category,
    t.opened_at,
    c.full_name AS customer,
    a.full_name AS agent
FROM tickets t
JOIN customers c ON c.customer_id = t.customer_id
JOIN agents a ON a.agent_id = t.agent_id
WHERE t.status IN ('open', 'pending')
   OR t.status IS NULL
ORDER BY t.opened_at, t.ticket_id;
