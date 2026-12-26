-- Which customers have a missing email?
SELECT
    customer_id,
    full_name,
    city
FROM customers
WHERE email IS NULL
   OR TRIM(email) = ''
ORDER BY customer_id;
