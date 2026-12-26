-- Which customers have more than one ticket?
SELECT
    c.customer_id,
    c.full_name,
    COUNT(*) AS ticket_count
FROM tickets t
JOIN customers c ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(*) > 1
ORDER BY ticket_count DESC, c.customer_id;
