--Queries
--Q1 all satalites and owners
SELECT
    s.sat_name,
    s.sat_type,
    o.short_name_state AS organization
FROM satellites s
JOIN organizations o
    ON s.sat_owner = o.org_code
ORDER BY s.sat_name;
--q2 Count satellites owned by each organization
SELECT
o.short_name_short,
Count(nomad_id) AS total_satellites
From organizations o
Left Join satellites s
On o.org_code = s.sat_owner
Group by  o.org_code, o.short_name_state
ORDER BY total_satellites DESC;
--q3 finds the newest and oldest launch dates
Select
Min(launch_dates) as newest_launch
Max(launch_dates) as oldest_launch
From launches
--q4 

--Query ideas
--Get all starlink satellites
--Get the ISS
--Get all US satellites

--1Q name all the satalites