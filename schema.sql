CREATE SCHEMA IF NOT EXISTS SatelliteTrack;
-- USE SatelliteTrack;

CREATE TABLE IF NOT EXISTS organizations;
CREATE TABLE IF NOT EXISTS orbit_data;
CREATE TABLE IF NOT EXISTS launch_sites;
CREATE TABLE IF NOT EXISTS launches; 
CREATE TABLE IF NOT EXISTS satellites;

CREATE TABLE satellites (
    norad_id INT,
    launch_tag VARCHAR(10) NOT NULL,
    piece VARCHAR(10),
    sat_name VARCHAR(100),
    sat_type VARCHAR(10) NOT NULL DEFAULT 'P',
    payload_name VARCHAR(100),
    sat_owner VARCHAR(10) NOT NULL,
    oporbit VARCHAR(10) NOT NULL,
    PRIMARY KEY (satcat_id),
    CONSTRAINT fk_norad_id
        FOREIGN KEY (norad_id) REFERENCES orbit_data (norad_id),
    CONSTRAINT fk_sat_owner
        FOREIGN KEY (sat_owner) REFERENCES organizations (org_code),
    CONSTRAINT uq_norad_id
        UNIQUE (norad_id),
    CONSTRAINT uq_launch_tag
        UNIQUE (launch_tag),
    CONSTRAINT uq_sat_name
        UNIQUE (sat_name),
    
);

CREATE TABLE orbit_data (
    norad_id INT PRIMARY KEY,
    epoch_ts DECIMAL(12, 6),
    TLE1 VARCHAR(69) NOT NULL,
    TLE2 VARCHAR(69) NOT NULL,
    PRIMARY KEY (norad_id, epoch_ts),

);

CREATE TABLE launches (
    norad_id INT,
    launch_site VARCHAR(10),
    launch_date VARCHAR(12),
    PRIMARY KEY (norad_id, launch_site),
    CONSTRAINT fk_launches_norad-id
        FOREIGN KEY (norad_id) REFERENCES satellites (norad_id),
    CONSTRAINT fk_launches_launchsite
        FOREIGN KEY (launch_site) REFERENCES launch_sites (launch_site),
    
);

CREATE TABLE launch_sites (
    launch_site VARCHAR(10) PRIMARY KEY,
    u_code VARCHAR(10 NOT NULL), --U code might not be needed since repeates in data
    parent VARCHAR(12) FOREIGN KEY NOT NULL,
    short_name VARCHAR(50) NOT NULL,
    full_name VARCHAR(100),
    location_name VARCHAR(100),
    longitude DOUBLE,
    latitude DOUBLE,
    PRIMARY KEY (launch_site),
    CONSTRAINT fk_launch-sites_organizations
        FOREIGN KEY (parent) REFERENCES organizations (org_code)
);

CREATE TABLE organizations(
    short_name_state VARCHAR(50) NOT NULL,
    long_name_state VARCHAR(200) NOT NULL,
    PRIMARY KEY (org_code),
);



--Data insertion

INSERT INTO satellites (norad_id, launch_tag, piece, sat_name, sat_type, payload_name, sat_owner, oporbit)
VALUES ();

INSERT INTO orbit_data (norad_id, epoch_ts, TLE1, TLE2)
VALUES ();

INSERT INTO launches (norad_id, launch_site, launch_date)
VALUES ();

INSERT INTO launch_sites (launch_site, u_code, parent ,short_name, full_name, location_name, longitude, latitude)
VALUES ();

INSERT INTO organizations (org_code, short_name_state,long_name_state)
VALUES ();

USE SatelliteTrack;

-- Enable local file loading if disabled on the server
SET GLOBAL local_infile = 1;

-- Load Organizations
LOAD DATA LOCAL INFILE '/path/to/organizations.csv'
INTO TABLE organizations
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load Launch Sites
LOAD DATA LOCAL INFILE '/path/to/launch_sites.csv'
INTO TABLE launch_sites
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load Satellites
LOAD DATA LOCAL INFILE '/path/to/satellites.csv'
INTO TABLE satellites
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load Launches
LOAD DATA LOCAL INFILE '/path/to/launches.csv'
INTO TABLE launches
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load Orbit Data (2,400+ rows loads in milliseconds)
LOAD DATA LOCAL INFILE '/path/to/orbit_data.csv'
INTO TABLE orbit_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- TODO STEP1 : Implement the Schema and Populate the Database
-- TODO STEP2 : Write Queries to Demonstrate Database Functionality
-- TODO STEP3 : Implement Automation Using Triggers, a Stored Procedure, and a Function





