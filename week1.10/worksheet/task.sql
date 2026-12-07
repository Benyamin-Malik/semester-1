-- W1
-- W2

-- W3

-- W4

-- W5
SELECT m.membership,COUNT(m.membership) AS number_of_members,SUM(t.cost) AS total_cost
FROM members m JOIN trips t 
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY m.membership;



