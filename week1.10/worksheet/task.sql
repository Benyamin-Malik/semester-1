
-- W1
SELECT m.membership,COUNT(t.trip_id) AS number_of_trips,SUM(ROUND(t.cost,2)) AS total_cost
FROM members m JOIN trips t 
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY number_of_trips DESC;

-- W2
SELECT m.first_name,m.last_name,COUNT(t.trip_id) AS number_of_trips
FROM members m JOIN trips t
ON m.member_id = t.member_id
GROUP BY m.first_name,m.last_name
HAVING number_of_trips >10
ORDER BY number_of_trips DESC,m.Last_name ASC;

-- W3
SELECT t.trip_id,m.last_name,s.name,t.duration_mins
FROM  trips t 
JOIN stations s ON s.station_id = t.start_station
JOIN members m ON m.member_id = t.member_id 
WHERE duration_mins >60
ORDER BY duration_mins DESC;

-- W4
SELECT s.name,COUNT(trip_id) AS total_trips
FROM stations s JOIN trips t
On s.station_id=t.start_station
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.name
HAVING total_trips >5
ORDER BY total_trips DESC,s.name ASC;

-- W5
SELECT m.last_name,SUM(ROUND(t.cost,3)) AS total_cost
FROM  trips t 
JOIN members m ON m.member_id = t.member_id
JOIN bikes b ON b.bike_id = t.bike_id
WHERE b.bike_type ='electric'
GROUP BY m.last_name
HAVING total_cost >50
ORDER BY total_cost DESC;





