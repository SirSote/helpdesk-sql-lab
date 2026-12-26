-- Which tickets closed before they opened?
SELECT
    ticket_id,
    opened_at,
    closed_at
FROM tickets
WHERE closed_at IS NOT NULL
  AND closed_at < opened_at
ORDER BY ticket_id;
