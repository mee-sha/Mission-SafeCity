USE mission_safecity;

-- =====================================================
-- SECTION 2: BUSINESS ANALYSIS QUERIES
-- =====================================================

-- =====================================================
-- Query 1
-- Business Question: How many incidents have been reported?
-- =====================================================

SELECT COUNT(*) AS Total_Incidents
FROM incidents;

-- =====================================================
-- Query 2
-- Business Question: Which zones experience the highest number of incidents?
-- =====================================================

SELECT
    l.Zone,
    COUNT(i.Incident_ID) AS Total_Incidents
FROM incidents i
JOIN locations l
ON i.Location_ID = l.Location_ID
GROUP BY l.Zone
ORDER BY Total_Incidents DESC;

-- =====================================================
-- Query 3
-- Business Question: Which incident types are reported most frequently?
-- =====================================================

SELECT
    it.Incident_Name,
    COUNT(i.Incident_ID) AS Total_Incidents
FROM incidents i
JOIN incident_types it
ON i.Incident_Type_ID = it.Incident_Type_ID
GROUP BY it.Incident_Name
ORDER BY Total_Incidents DESC;

-- =====================================================
-- Query 4
-- Business Question: Which locations have the highest number of incidents?
-- =====================================================

SELECT
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    COUNT(i.Incident_ID) AS Total_Incidents
FROM incidents i
JOIN locations l
ON i.Location_ID = l.Location_ID
GROUP BY l.Location_ID, l.Area_Name, l.Zone
ORDER BY Total_Incidents DESC
LIMIT 10;

-- =====================================================
-- Query 5
-- Business Question: Which risk level has the highest number of incidents?
-- =====================================================

SELECT
    l.Risk_Level,
    COUNT(i.Incident_ID) AS Total_Incidents
FROM incidents i
JOIN locations l
ON i.Location_ID = l.Location_ID
GROUP BY l.Risk_Level
ORDER BY Total_Incidents DESC;

-- =====================================================
-- Query 6
-- Business Question: How many incidents occurred during each shift?
-- =====================================================

SELECT
    Shift,
    COUNT(*) AS Total_Incidents
FROM incidents
GROUP BY Shift
ORDER BY Total_Incidents DESC;

-- =====================================================
-- Query 7
-- Business Question: What is the average emergency response time by zone?
-- =====================================================

SELECT
    l.Zone,
    ROUND(AVG(i.Response_Time_Minutes),2) AS Avg_Response_Time
FROM incidents i
JOIN locations l
ON i.Location_ID = l.Location_ID
GROUP BY l.Zone
ORDER BY Avg_Response_Time;

-- =====================================================
-- Query 8
-- Business Question: What is the average response time for each incident type?
-- =====================================================

SELECT
    it.Incident_Type,
    ROUND(AVG(i.Response_Time_Minutes), 2) AS Avg_Response_Time
FROM incidents i
JOIN incident_types it
ON i.Incident_Type_ID = it.Incident_Type_ID
GROUP BY it.Incident_Type
ORDER BY Avg_Response_Time DESC;

-- =====================================================
-- Query 9
-- Business Question: How many incidents occurred under different weather conditions?
-- =====================================================

SELECT
    Weather,
    COUNT(*) AS Total_Incidents
FROM incidents
GROUP BY Weather
ORDER BY Total_Incidents DESC;

-- =====================================================
-- Query 10
-- Business Question: How many incidents involved the use of a panic button?
-- =====================================================

SELECT
    Panic_Button_Used,
    COUNT(*) AS Total_Incidents
FROM incidents
GROUP BY Panic_Button_Used
ORDER BY Total_Incidents DESC;

-- =====================================================
-- Query 11
-- Business Question: Which locations have the highest CCTV coverage?
-- =====================================================

SELECT
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    i.CCTV_Count
FROM infrastructure i
JOIN locations l
ON i.Location_ID = l.Location_ID
ORDER BY i.CCTV_Count DESC;


-- =====================================================
-- Query 12
-- Business Question: Which zones have the highest number of police booths?
-- =====================================================

SELECT
    l.Zone,
    SUM(i.Police_Booth_Count) AS Total_Police_Booths
FROM infrastructure i
JOIN locations l
ON i.Location_ID = l.Location_ID
GROUP BY l.Zone
ORDER BY Total_Police_Booths DESC;

-- =====================================================
-- Query 13
-- Business Question: Which zones have the highest average street lighting availability?
-- =====================================================

SELECT
    l.Zone,
    ROUND(AVG(i.Streetlight_Count),2) AS Avg_Streetlights
FROM infrastructure i
JOIN locations l
ON i.Location_ID = l.Location_ID
GROUP BY l.Zone
ORDER BY Avg_Streetlights DESC;

-- =====================================================
-- Query 14
-- Business Question: Which High Risk locations have poor safety infrastructure?
-- =====================================================

SELECT
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    i.CCTV_Count,
    i.Streetlight_Count,
    i.Police_Booth_Count
FROM infrastructure i
JOIN locations l
ON i.Location_ID = l.Location_ID
WHERE l.Risk_Level='High'
ORDER BY
    i.CCTV_Count,
    i.Streetlight_Count,
    i.Police_Booth_Count;
    
-- =====================================================
-- Query 15
-- Business Question: Which locations should be prioritized for infrastructure investment?
-- =====================================================

SELECT
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    COUNT(inc.Incident_ID) AS Total_Incidents,
    inf.CCTV_Count,
    inf.Streetlight_Count,
    inf.Police_Booth_Count
FROM locations l
JOIN incidents inc
ON l.Location_ID=inc.Location_ID
JOIN infrastructure inf
ON l.Location_ID=inf.Location_ID
GROUP BY
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    inf.CCTV_Count,
    inf.Streetlight_Count,
    inf.Police_Booth_Count
ORDER BY
    Total_Incidents DESC,
    inf.CCTV_Count ASC,
    inf.Streetlight_Count ASC,
    inf.Police_Booth_Count ASC
LIMIT 10;

-- =====================================================
-- Query 16
-- Business Question: Which age groups are most affected by reported incidents?
-- =====================================================

SELECT
CASE
WHEN Victim_Age <18 THEN 'Under 18'
WHEN Victim_Age BETWEEN 18 AND 25 THEN '18-25'
WHEN Victim_Age BETWEEN 26 AND 35 THEN '26-35'
WHEN Victim_Age BETWEEN 36 AND 45 THEN '36-45'
WHEN Victim_Age BETWEEN 46 AND 60 THEN '46-60'
ELSE 'Above 60'
END AS Age_Group,
COUNT(*) AS Total_Incidents
FROM incidents
GROUP BY Age_Group
ORDER BY Total_Incidents DESC;

-- =====================================================
-- Query 17
-- Business Question: Which incident types most frequently involved panic button activation?
-- =====================================================

SELECT
    it.Incident_Type,
    COUNT(*) AS Panic_Button_Uses
FROM incidents i
JOIN incident_types it
ON i.Incident_Type_ID=it.Incident_Type_ID
WHERE Panic_Button_Used='Yes'
GROUP BY it.Incident_Type
ORDER BY Panic_Button_Uses DESC;

-- =====================================================
-- Query 18
-- Business Question: Which incident types have the slowest average emergency response time?
-- =====================================================

SELECT
    it.Incident_Type,
    ROUND(AVG(i.Response_Time_Minutes),2) AS Avg_Response_Time
FROM incidents i
JOIN incident_types it
ON i.Incident_Type_ID=it.Incident_Type_ID
GROUP BY it.Incident_Type
ORDER BY Avg_Response_Time DESC;

-- =====================================================
-- Query 19
-- Business Question: Which shifts experience the slowest average emergency response time?
-- =====================================================

SELECT
    Shift,
    ROUND(AVG(Response_Time_Minutes),2) AS Avg_Response_Time
FROM incidents
GROUP BY Shift
ORDER BY Avg_Response_Time DESC;

-- =====================================================
-- Query 20
-- Business Question: Which weather conditions are associated with the slowest emergency response?
-- =====================================================

SELECT
    Weather,
    ROUND(AVG(Response_Time_Minutes),2) AS Avg_Response_Time
FROM incidents
GROUP BY Weather
ORDER BY Avg_Response_Time DESC;

-- =====================================================
-- Query 21
-- Business Question: Which Top 10 locations require immediate police intervention?
-- =====================================================

SELECT
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    COUNT(i.Incident_ID) AS Total_Incidents,
    ROUND(AVG(i.Response_Time_Minutes),2) AS Avg_Response_Time
FROM incidents i
JOIN locations l
ON i.Location_ID=l.Location_ID
GROUP BY
    l.Location_ID,
    l.Area_Name,
    l.Zone
ORDER BY
    Total_Incidents DESC,
    Avg_Response_Time DESC
LIMIT 10;


-- =====================================================
-- Query 22
-- Business Question: Which zones should receive additional police personnel?
-- =====================================================

SELECT
    l.Zone,
    COUNT(i.Incident_ID) AS Total_Incidents,
    ROUND(AVG(i.Response_Time_Minutes),2) AS Avg_Response_Time
FROM incidents i
JOIN locations l
ON i.Location_ID=l.Location_ID
GROUP BY l.Zone
ORDER BY
    Total_Incidents DESC,
    Avg_Response_Time DESC;
    
-- =====================================================
-- Query 23
-- Business Question: Which incident types should be prioritized for public awareness campaigns?
-- =====================================================

SELECT
    it.Incident_Type,
    COUNT(i.Incident_ID) AS Total_Incidents,
    ROUND(AVG(i.Response_Time_Minutes),2) AS Avg_Response_Time
FROM incidents i
JOIN incident_types it
ON i.Incident_Type_ID = it.Incident_Type_ID
GROUP BY it.Incident_Type
ORDER BY Total_Incidents DESC, Avg_Response_Time DESC;
    
-- =====================================================
-- Query 24
-- Business Question: Which locations demonstrate the best emergency response performance?
-- =====================================================

SELECT
    l.Location_ID,
    l.Area_Name,
    ROUND(AVG(i.Response_Time_Minutes),2) AS Avg_Response_Time,
    COUNT(i.Incident_ID) AS Total_Incidents
FROM incidents i
JOIN locations l
ON i.Location_ID=l.Location_ID
GROUP BY
    l.Location_ID,
    l.Area_Name
ORDER BY
    Avg_Response_Time ASC,
    Total_Incidents ASC
LIMIT 10;


-- =====================================================
-- Query 25
-- Business Question: What is the Executive Safety Performance Summary for each location?
-- =====================================================

SELECT
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    l.Risk_Level,
    COUNT(inc.Incident_ID) AS Total_Incidents,
    ROUND(AVG(inc.Response_Time_Minutes),2) AS Avg_Response_Time,
    inf.CCTV_Count,
    inf.Streetlight_Count,
    inf.Police_Booth_Count
FROM locations l
JOIN incidents inc
ON l.Location_ID=inc.Location_ID
JOIN infrastructure inf
ON l.Location_ID=inf.Location_ID
GROUP BY
    l.Location_ID,
    l.Area_Name,
    l.Zone,
    l.Risk_Level,
    inf.CCTV_Count,
    inf.Streetlight_Count,
    inf.Police_Booth_Count
ORDER BY
    Total_Incidents DESC,
    Avg_Response_Time DESC;
    
show tables;