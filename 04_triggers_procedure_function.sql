-- Triggers
  -- T1 This trigger gurentees that the TLE's are in the correct format
  DELIMITER //
  CREATE TRIGGER tle_check
  BEFORE INSERT ON orbit_data
  FOR EACH ROW
  BEGIN

  IF LEFT(NEW.TLE1, 2) <> '1 ' OR LEFT(NEW.TLE2, 2) <> '2 ' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'TLE lines must start with "1 " and "2 "';
  END IF
  
  IF CHAR_LENGTH(NEW.TLE1) <> 69 OR CHAR_LENGTH(NEW.TLE2) <> 69 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Each TLE should be exactly 69 characters long'
  END IF 

  END //
  DELIMITER ;


	-- trigger on launch_site with missing lat and long data, prompt user to enter data or procede?
  -- TODO UPDATE trigger

  DELIMITER //
  DELIMITER ;
	-- maybe we calculate current lat and long
  -- TODO DELETE trigger

  DELIMITER //
  

  DELIMITER ;

-- This procedure returns the number of satellites launched between a date range.
DELIMITER //
CREATE PROCEDURE CalculateLaunchCount(IN beginning_date DATE, IN end_date DATE)
BEGIN
	SELECT count(*) AS launch_count
	FROM launches
	WHERE launch_date >= beginning_date
	AND launch_date < end_date;
END//
DELIMITER ;

CALL CalculateLaunchCount('1960-01-01', '1965-01-01');