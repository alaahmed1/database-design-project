USE ticket_management;

-- 1. All tickets
SELECT COUNT(*) AS ticket_count
FROM ticket;

-- 2. Open tickets
SELECT COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'Open';

-- 3. Different requesters
SELECT COUNT(DISTINCT requester_id) AS requester_count
FROM ticket;

-- 4. Tickets per category, smallest count first
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count, category_id;

-- 5. Lowest and highest tag 
SELECT MIN(tag_id) AS min_tag_id, MAX(tag_id) AS max_tag_id
FROM ticket_tag;

-- 6. More than one tag
SELECT ticket_id, COUNT(*) AS tag_count
FROM ticket_tag
GROUP BY ticket_id
HAVING COUNT(*) > 1
ORDER BY ticket_id;

-- 7. Open tickets per category
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
WHERE status = 'Open'
GROUP BY category_id
ORDER BY category_id;

-- 8. More than one ticket
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
HAVING COUNT(*) > 1
ORDER BY category_id;

-- 9. Order DESC
SELECT category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count DESC, category_id;

-- 10a. Filter in WHERE
SELECT c.category_id, t.ticket_number
FROM ticket_category c
LEFT JOIN ticket t ON c.category_id = t.category_id
WHERE t.status = 'Open'
ORDER BY c.category_id, t.ticket_number;

-- 10b. Filter in ON
SELECT c.category_id, t.ticket_number
FROM ticket_category c
LEFT JOIN ticket t
       ON c.category_id = t.category_id AND t.status = 'Open'
ORDER BY c.category_id, t.ticket_number;

-- 11. Top two categories
SELECT TOP 2 category_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY category_id
ORDER BY ticket_count DESC, category_id;

-- 12a. Broken query
SELECT c.category_id, COUNT(*) AS ticket_count
FROM ticket_category c
JOIN ticket t ON t.category_id = c.category_id
WHERE ticket_count > 1
GROUP BY c.category_id;

-- 12b. Fixed query
SELECT c.category_id, COUNT(*) AS ticket_count
FROM ticket_category c
JOIN ticket t ON t.category_id = c.category_id
GROUP BY c.category_id
HAVING COUNT(*) > 1
ORDER BY c.category_id;