
-- =====================================================
-- MISSION SAFECITY DATABASE SETUP
-- =====================================================

CREATE DATABASE IF NOT EXISTS mission_safecity;
USE mission_safecity;

-- =====================================================
-- TABLE 1 : LOCATIONS
-- =====================================================

CREATE TABLE locations (
    Location_ID VARCHAR(10) PRIMARY KEY,
    Area_Name VARCHAR(100),
    Zone VARCHAR(20),
    Risk_Level VARCHAR(20),
    Latitude DECIMAL(9,6),
    Longitude DECIMAL(9,6)
);

-- =====================================================
-- TABLE 2 : INFRASTRUCTURE
-- =====================================================

CREATE TABLE infrastructure (
    Infrastructure_ID VARCHAR(10) PRIMARY KEY,
    Location_ID VARCHAR(10),
    CCTV_Count INT,
    Streetlight_Count INT,
    Police_Booth_Count INT,
    Risk_Level VARCHAR(20),
    FOREIGN KEY (Location_ID)
        REFERENCES locations(Location_ID)
);

-- =====================================================
-- TABLE 3 : DEVICES
-- =====================================================

CREATE TABLE devices (
    Device_ID VARCHAR(10) PRIMARY KEY,
    Device_Type VARCHAR(50)
);

-- =====================================================
-- TABLE 4 : INCIDENT TYPES
-- =====================================================

CREATE TABLE incident_types (
    Incident_Type_ID VARCHAR(10) PRIMARY KEY,
    Incident_Type VARCHAR(100),
    Severity VARCHAR(20)
);

-- =====================================================
-- TABLE 5 : RESPONSE OUTCOMES
-- =====================================================

CREATE TABLE response_outcomes (
    Outcome_ID VARCHAR(10) PRIMARY KEY,
    Response_Outcome VARCHAR(50)
);

-- =====================================================
-- TABLE 6 : INCIDENTS
-- =====================================================

CREATE TABLE incidents (
    Incident_ID VARCHAR(10) PRIMARY KEY,
    Incident_Date DATE,
    Incident_Time TIME,
    Location_ID VARCHAR(10),
    Device_ID VARCHAR(10),
    Incident_Type_ID VARCHAR(10),
    Outcome_ID VARCHAR(10),
    Victim_Age INT,
    Panic_Button_Used VARCHAR(10),
    Response_Time_Minutes INT,
    Weather VARCHAR(30),
    Witness_Count INT,
    Shift VARCHAR(20),

    FOREIGN KEY (Location_ID)
        REFERENCES locations(Location_ID),

    FOREIGN KEY (Device_ID)
        REFERENCES devices(Device_ID),

    FOREIGN KEY (Incident_Type_ID)
        REFERENCES incident_types(Incident_Type_ID),

    FOREIGN KEY (Outcome_ID)
        REFERENCES response_outcomes(Outcome_ID)
);