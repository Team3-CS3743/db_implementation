-- Queries
-- Q1 all satalites and owners
SELECT
    s.sat_name,
    s.sat_type,
    o.short_name_state AS organization
FROM satellites s
JOIN organizations o
    ON s.sat_owner = o.org_code
ORDER BY s.sat_name;
-- q2 Count satellites owned by each organization
SELECT
o.short_name_state,
Count(norad_id) AS total_satellites
From organizations o
Left Join satellites s
On o.org_code = s.sat_owner
Group by  o.org_code, o.short_name_state
ORDER BY total_satellites DESC;
-- q3 finds the newest and oldest launch dates
Select
Min(launch_date) as newest_launch,
Max(launch_date) as oldest_launch
From launches;
-- q4 
SELECT
s.sat_name,
l.launch_date,
ls.short_name,
ls.location_name
From satellites s
    JOIN launches l
        ON s.norad_id = l.norad_id
    Join launch_sites ls
        ON l.launch_site = ls.launch_site
ORDER BY l.launch_date;
-- q5
SELECT DISTINCT sat_type
From satellites
ORDER BY sat_type;
-- Q6 find  on a particticarlor date
-- Find satellites launched after January 1, 2021.

SELECT
 s.sat_name,
 l.launch_date
FROM satellites s
JOIN launches l
 ON s.norad_id = l.norad_id
WHERE l.launch_date > '2021-01-01'
ORDER BY l.launch_date DESC;

SELECT
    o.short_name_state,
    COUNT(s.norad_id) AS total_satellites
FROM organizations o
JOIN satellites s
    ON o.org_code = s.sat_owner
GROUP BY o.org_code, o.short_name_state
HAVING COUNT(s.norad_id) >
(
    SELECT AVG(satellite_count)
    FROM
    (
        SELECT COUNT(*) AS satellite_count
        FROM satellites
        GROUP BY sat_owner
    ) AS organization_totals
)
ORDER BY total_satellites DESC;

SELECT
    CONCAT(s.sat_name, ' - ', s.sat_type)
        AS satellite_description,
    o.long_name_state AS organizations,
    l.launch_date,
    ls.full_name AS launch_facility
FROM satellites s
JOIN organizations o
    ON s.sat_owner = o.org_code
JOIN launches l
    ON s.norad_id = l.norad_id
JOIN launch_sites ls
    ON l.launch_site = ls.launch_site
ORDER BY s.sat_name;

-- Query ideas
-- Get all starlink satellites
-- Get the ISS
-- Get all US satellites

-- 1Q name all the satalites