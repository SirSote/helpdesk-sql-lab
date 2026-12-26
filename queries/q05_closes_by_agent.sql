-- Which agent closed the most tickets?
SELECT
    a.agent_id,
    a.full_name,
    a.team,
    COUNT(*) AS closed_count
FROM tickets t
JOIN agents a ON a.agent_id = t.agent_id
WHERE t.status = 'closed'
GROUP BY a.agent_id, a.full_name, a.team
ORDER BY closed_count DESC, a.agent_id;
