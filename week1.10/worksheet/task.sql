-- W1
SELECT m.membership,COUNT(m.membership) AS number_of_members,SUM(t.cost) AS total_cost
FROM members m JOIN trips t 
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY m.membership;
-- W2
SELECT m.first_name,m.last_name,COUNT(t.trip_id) AS number_of_trips
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY m.first_name,m.last_name
HAVING number_of_trips >10
ORDER BY number_of_trips DESC,m.Last_name ASC;



-- W3

-- W4

-- W5




