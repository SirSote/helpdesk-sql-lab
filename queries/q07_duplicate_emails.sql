-- Which customer emails appear more than once?
SELECT
    email,
    COUNT(*) AS customer_rows,
    GROUP_CONCAT(customer_id) AS customer_ids
FROM customers
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1
ORDER BY email;
