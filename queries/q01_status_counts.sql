-- How many tickets are in each status? Include rows whose status is blank.
SELECT
    COALESCE(status, '(blank)') AS status,
    COUNT(*) AS ticket_count
FROM tickets
GROUP BY status
ORDER BY ticket_count DESC, status;
