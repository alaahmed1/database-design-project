-- 1. All ticket columns (3 rows)
SELECT * FROM ticket;

-- 2. Company names, A to Z
SELECT company_name AS company_name
FROM customer_profile
ORDER BY company_name ASC;

-- 3. Open tickets
SELECT * FROM ticket
WHERE status = 'Open';

-- 4. Email or Chat tickets
SELECT * FROM ticket
WHERE channel = 'Email' OR channel = 'Chat';

-- 5. Top-level categories
SELECT * FROM ticket_category
WHERE parent_category_id IS NULL;

-- 6. Messages of ticket 100, oldest first
SELECT * FROM ticket_message
WHERE ticket_id = 100
ORDER BY created_at ASC;

-- 7. Internal messages
SELECT * FROM ticket_message
WHERE is_internal = 1;

-- 8. Categories that start with L
SELECT * FROM ticket_category
WHERE category_name LIKE 'L%';

-- 9. Companies that contain e
SELECT * FROM customer_profile
WHERE company_name LIKE '%e%';

-- 10. Files that end with .png
SELECT * FROM ticket_attachment
WHERE file_name LIKE '%.png';

-- 11. Top 2 ticket numbers, highest first
SELECT TOP 2 * FROM ticket
ORDER BY ticket_number DESC;

-- 12. Top 3 users by name, A to Z
SELECT TOP 3 * FROM [user]
ORDER BY first_name ASC;