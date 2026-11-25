-- Triggers

-- T1 This trigger gurentees that the TLE's are in the correct format
DROP TRIGGER IF EXISTS tle_check;
DELIMITER //
CREATE TRIGGER tle_check
BEFORE INSERT ON orbit_data
FOR EACH ROW
BEGIN
	IF LEFT(NEW.TLE1, 2) <> '1 ' OR LEFT(NEW.TLE2, 2) <> '2 ' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'TLE lines must start with "1 " and "2 "';
	END IF;
	IF CHAR_LENGTH(NEW.TLE1) <> 69 OR CHAR_LENGTH(NEW.TLE2) <> 69 THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Each TLE should be exactly 69 characters long';
	END IF;
END //
DELIMITER ;

-- T2 This trigger ensures that sat_type conforms to specifications found here: https://planet4589.org/space/gcat/web/intro/type.html
DROP TRIGGER IF EXISTS check_sat_type_before_update;
DELIMITER //
CREATE TRIGGER check_sat_type_before_update
BEFORE UPDATE ON satellites
FOR EACH ROW
BEGIN
	IF NEW.sat_type LIKE "___P%" AND LEFT(NEW.sat_type, 1) <> 'D' THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'P is not permitted to be the sub type unless D is the coarse type.';
	END IF;
END //
DELIMITER ;

-- T3 This trigger works like the one above, but applies to inserts.
DROP TRIGGER IF EXISTS check_sat_type_before_insert;
DELIMITER //
CREATE TRIGGER check_sat_type_before_insert
BEFORE INSERT ON satellites
FOR EACH ROW
BEGIN
	IF NEW.sat_type LIKE "___P%" AND LEFT(NEW.sat_type, 1) <> 'D' THEN -- if the 4th character is P and the first character is not D
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'P is not permitted to be the sub type unless D is the coarse type.';
	END IF;
END //
DELIMITER ;

-- T4 This trigger creates an audit log in tle_delete_logs whenever an entry in orbit_data is deleted.
DROP TRIGGER IF EXISTS create_tle_delete_log_entry;
DELIMITER //
CREATE TRIGGER create_tle_delete_log_entry
AFTER DELETE ON orbit_data
FOR EACH ROW
BEGIN
	INSERT INTO tle_delete_logs (norad_id, day_deleted)
    VALUES (OLD.norad_id, NOW());
END //
DELIMITER ;

-- Procedures

-- This procedure returns the number of satellites launched between a date range.
DROP PROCEDURE IF EXISTS CalculateLaunchCount;
DELIMITER //
CREATE PROCEDURE CalculateLaunchCount(IN beginning_date DATE, IN end_date DATE)
BEGIN
	SELECT count(*) AS launch_count
	FROM launches
	WHERE launch_date >= beginning_date
	AND launch_date < end_date;
END//
DELIMITER ;

-- Views

-- This view shows the total count of satellites that are owned by each organization, for organizations that own more than the average number of satellites.
DROP VIEW IF EXISTS satellite_count_by_organization;
CREATE VIEW satellite_count_by_organization AS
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

-- Demonstrations

-- Example of satellite_count_by_organization view
SELECT * FROM satellite_count_by_organization;

-- Example of calling CalculateLaunchCount
CALL CalculateLaunchCount('1960-01-01', '1965-01-01');

-- This insert will fail based on T1 tle_check
INSERT INTO orbit_data (norad_id, epoch_ts, TLE1, TLE2) VALUES
    (5, 58010.0, '4 00005U 58001A   58010.50000000  .00001234  00000-0  12345-4 0  9990', '5 00005  53.0542 120.4512 0001452  85.1234 275.0123 15.06412345100000');

-- This update will fail based on T2 check_sat_type_before_update
UPDATE satellites
SET sat_type = 'A  P'
WHERE norad_id = 5;

-- This insert will fail based on T3 check_sat_type_before_insert
INSERT INTO satellites (satcat_id, norad_id, launch_tag, piece, sat_name, sat_type, payload_name, sat_owner, oporbit) VALUES
    ('S12345', 12345, 'Test', 'Test', 'Test', 'A  P', 'Test', 'TST', 'TST');
    
-- Demonstration of T4 create_tle_delete_log_entry
SELECT count(*) 
FROM orbit_data 
WHERE norad_id = 11;

DELETE FROM orbit_data 
WHERE norad_id = 11;

SELECT * 
FROM tle_delete_logs 
WHERE norad_id = 11;