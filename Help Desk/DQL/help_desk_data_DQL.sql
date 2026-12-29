-- 1. All ticket columns (3 rows)
SELECT * FROM ticket;

-- 2. Ticket numbers with an alias, A to Z
SELECT ticket_number AS ticket_no
FROM ticket
ORDER BY ticket_no ASC;

-- 3. Open tickets
SELECT * FROM ticket
WHERE status = 'Open';

-- 4. Open tickets with High or Critical priority
SELECT * FROM ticket
WHERE status = 'Open'
  AND (priority = 'High' OR priority = 'Critical');

-- 5. Tickets with no asset
SELECT * FROM ticket
WHERE asset_id IS NULL;

-- 6. Ticket numbers that start with INC
SELECT * FROM ticket
WHERE ticket_number LIKE 'INC%';

-- 7. Asset tags that end with 02
SELECT * FROM asset
WHERE asset_tag LIKE '%02';

-- 8. Users with the letter a in their name
SELECT * FROM [user]
WHERE first_name LIKE '%a%';

-- 9. Active assets that are not assigned
SELECT * FROM asset
WHERE status <> 'Retired' AND assigned_to IS NULL;

-- 10. Breached SLA rows
SELECT sla_id, target_response_min, target_resolution_min
FROM ticket_sla
WHERE breached = 1;

-- 11. Top 2 newest tickets by ID
SELECT TOP 2 * FROM ticket
ORDER BY ticket_id DESC;

-- 12. Lowest response target
SELECT TOP 1 * FROM ticket_sla
WHERE target_response_min IS NOT NULL
ORDER BY target_response_min ASC;