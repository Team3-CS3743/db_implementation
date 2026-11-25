-- Queries
-- Q1 description: Gives a result set of all satalites for an organization
-- Program Application: A user can ask for an organization and all of its satellites and it will display on the globe.
--                      The SpaceX is a placeholder to display all the satellites for an organization
SELECT
    s.sat_name,
    s.sat_type,
    o.short_name_state AS org
FROM satellites s
JOIN organizations o
    ON s.sat_owner = o.org_code
WHERE o.short_name_state LIKE 'SpaceX'
ORDER BY s.sat_name;

-- Q2 List the number of satellites each organization has and only shows the organization that have more than 0 satellites
-- Program Application: Make an API call to db to display all organizations with satellites 
SELECT
o.short_name_state,
Count(norad_id) AS total_satellites
FROM organizations o
LEFT JOIN satellites s
ON o.org_code = s.sat_owner
GROUP BY  o.org_code, o.short_name_state
HAVING total_satellites >= 1
ORDER BY total_satellites DESC;

-- Q3 Finds the newest and oldest launch dates and then returns the names of the satellites
-- Program Application: A user can find the oldest satellite or the newest satellite based on launch date
SELECT l.launch_date, s.sat_name
FROM launches l
JOIN satellites s on s.norad_id = l.norad_id
WHERE l.launch_date = (SELECT Min(launch_date) FROM launches)
   OR l.launch_date = (SELECT Max(launch_date) FROM launches)
ORDER BY l.launch_date;

-- Q4 Order all the satellites from an organization depending on their launch date, and provide their name and location if provided
-- Program Application: A user can request to view all the satellites from an organization and the order of when the satellites launched
SELECT
s.sat_name,
l.launch_date,
ls.short_name,
ls.location_name,
o.short_name_state AS org
From satellites s
    JOIN launches l
        ON s.norad_id = l.norad_id
    Join launch_sites ls
        ON l.launch_site = ls.launch_site
	JOIN organizations o
    ON s.sat_owner = o.org_code
WHERE o.short_name_state LIKE 'SpaceX'
ORDER BY l.launch_date;

-- Q5 Select all satellite types
SELECT DISTINCT sat_type
FROM satellites
ORDER BY sat_type;

-- Q6 find  on a particticarlor date
-- Find satellites launched after January 1, 1965.
SELECT
 s.sat_name,
 l.launch_date
FROM satellites s
JOIN launches l
 ON s.norad_id = l.norad_id
WHERE l.launch_date > '1965-01-01'
ORDER BY l.launch_date DESC;


-- Q7 shows the total count of satellites that are owned by each organization, for organizations that own more than the average number of satellites.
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

-- Q8 show key information about satellites and launches
SELECT
    CONCAT(s.sat_name, ' - ', s.sat_type)
        AS satellite_description,
    o.long_name_state AS org,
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