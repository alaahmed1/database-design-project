--1. Counting ticket
SELECT	COUNT(t.ticket_id) AS ticket_count
FROM ticket t;

--2: Tickets with Open status
SELECT	COUNT(t.ticket_id) AS ticket_count
FROM ticket t WHERE t.status = 'Open';

--3: distinct requester count
SELECT	COUNT(DISTINCT t.requester_id) AS distinct_requester
FROM ticket t;

--4: tickets per team
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count, team_id;

--5: lowest and highest response target
SELECT MIN(target_response_min) AS min_response,
       MAX(target_response_min) AS max_response
FROM ticket_sla
WHERE sla_id IN (400, 402);

--6: more than one technician
SELECT ticket_id, COUNT(*) AS technician_count
FROM ticket_assignment
GROUP BY ticket_id
HAVING COUNT(*) > 1
ORDER BY ticket_id;

--7: hight or critical tickets
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
WHERE priority IN ('High', 'Critical')
GROUP BY team_id
ORDER BY team_id;

-- 8: more than one ticket per team
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
HAVING COUNT(*) > 1
ORDER BY team_id;

--9: DESC order of ticket count per team
SELECT team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count DESC, team_id;

--10a: filter in WHERE
SELECT tm.team_id, t.ticket_number
FROM team tm
LEFT JOIN ticket t ON tm.team_id = t.team_id
WHERE t.status = 'Open'
ORDER BY tm.team_id, t.ticket_number;

-- 10b: filter in ON
SELECT tm.team_id, t.ticket_number
FROM team tm
LEFT JOIN ticket t
       ON tm.team_id = t.team_id AND t.status = 'Open'
ORDER BY tm.team_id, t.ticket_number;

--11: top 2 teams
SELECT TOP 2 team_id, COUNT(*) AS ticket_count
FROM ticket
GROUP BY team_id
ORDER BY ticket_count DESC, team_id;

-- 12a: broken query
SELECT t.team_id, COUNT(*) AS ticket_count
FROM ticket t
WHERE ticket_count > 1
GROUP BY t.team_id;

-- 12b: fixed query
SELECT t.team_id, COUNT(*) AS ticket_count
FROM ticket t
GROUP BY t.team_id
HAVING COUNT(*) > 1
ORDER BY t.team_id;