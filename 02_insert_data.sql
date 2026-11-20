--Data insertion
SET GLOBAL local_infile = 1;

-- Load Organizations
LOAD DATA LOCAL INFILE 'Data\organizations.csv'
INTO TABLE organizations
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load Launch Sites
LOAD DATA LOCAL INFILE 'Data\launch_sites.csv'
INTO TABLE launch_sites
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load Orbit Data
LOAD DATA LOCAL INFILE 'Data\orbit_data.csv'
INTO TABLE orbit_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load Satellites
LOAD DATA LOCAL INFILE 'Data\satellites.csv'
INTO TABLE satellites
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Load Launches
LOAD DATA LOCAL INFILE 'Data\launches.csv'
INTO TABLE launches
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
























