-- Average hours-to-close for tickets that have both timestamps
-- and a close time that is not before the open time.
SELECT
    ROUND(AVG((julianday(closed_at) - julianday(opened_at)) * 24), 2) AS avg_hours_to_close,
    COUNT(*) AS tickets_in_average
FROM tickets
WHERE closed_at IS NOT NULL
  AND opened_at IS NOT NULL
  AND closed_at >= opened_at;
