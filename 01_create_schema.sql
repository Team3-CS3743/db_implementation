CREATE SCHEMA IF NOT EXISTS satellitetrack;
USE satellitetrack;

CREATE TABLE organizations(
    org_code VARCHAR(10),
    short_name_state VARCHAR(50) NOT NULL,
    long_name_state VARCHAR(200) NOT NULL,
    PRIMARY KEY (org_code)
);
CREATE TABLE launch_sites (
    launch_site VARCHAR(10),
    u_code VARCHAR(10) NOT NULL, 
    parent VARCHAR(10) NOT NULL,
    short_name VARCHAR(50) NOT NULL,
    full_name VARCHAR(100),
    location_name VARCHAR(100),
    longitude DOUBLE,
    latitude DOUBLE,
    PRIMARY KEY (launch_site),
    CONSTRAINT fk_launch_sites_organizations
        FOREIGN KEY (parent) REFERENCES organizations (org_code)
);
CREATE TABLE satellites (
    satcat_id VARCHAR(6),
    norad_id INT NOT NULL,
    launch_tag VARCHAR(10) NOT NULL,
    piece VARCHAR(20),
    sat_name VARCHAR(100),
    sat_type VARCHAR(10) NOT NULL,
    payload_name VARCHAR(200),
    sat_owner VARCHAR(10),
    oporbit VARCHAR(10) NOT NULL,
    PRIMARY KEY (satcat_id),
    CONSTRAINT fk_sat_owner
        FOREIGN KEY (sat_owner) REFERENCES organizations (org_code),
    CONSTRAINT uq_norad_id
        UNIQUE (norad_id),
    CONSTRAINT uq_sat_name
        UNIQUE (sat_name)
);
CREATE TABLE orbit_data (
    norad_id INT,
    epoch_ts DECIMAL(14, 8),
    TLE1 VARCHAR(69) NOT NULL,
    TLE2 VARCHAR(69) NOT NULL,
    PRIMARY KEY (norad_id, epoch_ts),
    CONSTRAINT fk_orbit_norad_id
        FOREIGN KEY (norad_id) REFERENCES satellites (norad_id)
);
CREATE TABLE launches (
    norad_id INT NOT NULL,
    launch_site VARCHAR(10),
    launch_date DATE,
    PRIMARY KEY (norad_id, launch_site),
    CONSTRAINT fk_launches_norad_id
        FOREIGN KEY (norad_id) REFERENCES satellites (norad_id),
    CONSTRAINT fk_launches_launchsite
        FOREIGN KEY (launch_site) REFERENCES launch_sites (launch_site)
);

CREATE TABLE tle_delete_logs (
	log_id INT AUTO_INCREMENT,
    norad_id INT NOT NULL,
    day_deleted DATE NOT NULL,
    PRIMARY KEY(log_id)
);





-- TODO STEP1 : Implement the Schema and Populate the Database
-- TODO STEP2 : Write Queries to Demonstrate Database Functionality
-- TODO STEP3 : Implement Automation Using Triggers, a Stored Procedure, and a Function
