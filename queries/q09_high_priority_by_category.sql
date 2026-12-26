-- For each category, how many tickets are high priority?
SELECT
    category,
    COUNT(*) AS high_priority_count
FROM tickets
WHERE priority = 'high'
GROUP BY category
ORDER BY high_priority_count DESC, category;
