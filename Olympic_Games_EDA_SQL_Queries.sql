
-- Olympic Games EDA SQL Queries

-- Q1: Hosting Frequency Trend
SELECT Year, COUNT(DISTINCT City) AS Hosting_Cities
FROM athlete_events
GROUP BY Year
ORDER BY Year;

-- Q2: Total Events per Year
SELECT Year, COUNT(DISTINCT Event) AS Total_Events
FROM athlete_events
GROUP BY Year
ORDER BY Year;

-- Q3: Total Participants per Year
SELECT Year, COUNT(ID) AS Total_Participants
FROM athlete_events
GROUP BY Year
ORDER BY Year;

-- Q4: Emerging Sports (First Appearance)
SELECT Sport, MIN(Year) AS First_Appearance
FROM athlete_events
GROUP BY Sport
ORDER BY First_Appearance DESC;

-- Q5: Sport Popularity (Total Participants)
SELECT Sport, COUNT(ID) AS Participants
FROM athlete_events
GROUP BY Sport
ORDER BY Participants DESC;

-- Q6: Region-Sport Medal Count
SELECT nr.region, ae.Sport, COUNT(ae.Medal) AS Medals
FROM athlete_events ae
JOIN noc_regions nr ON ae.NOC = nr.NOC
WHERE ae.Medal IS NOT NULL
GROUP BY nr.region, ae.Sport
ORDER BY Medals DESC;

-- Q7: Gender Event Distribution
SELECT Sex, COUNT(DISTINCT Event) AS Event_Count
FROM athlete_events
GROUP BY Sex;

-- Q8: New Events Introduced
SELECT Event, MIN(Year) AS First_Introduced
FROM athlete_events
GROUP BY Event
ORDER BY First_Introduced DESC;

-- Q9: Discontinued Events
SELECT Event, MAX(Year) AS Last_Appeared
FROM athlete_events
GROUP BY Event
ORDER BY Last_Appeared;

-- Q10: Average Height per Year
SELECT Year, AVG(Height) AS Avg_Height
FROM athlete_events
GROUP BY Year
ORDER BY Year;

-- Q11: Average Weight per Year
SELECT Year, AVG(Weight) AS Avg_Weight
FROM athlete_events
GROUP BY Year
ORDER BY Year;

-- Q12: Dominant Countries by Total Medals
SELECT NOC, COUNT(Medal) AS Total_Medals
FROM athlete_events
WHERE Medal IS NOT NULL
GROUP BY NOC
ORDER BY Total_Medals DESC;

-- Q13: Countries Winning Gold Across Editions
SELECT NOC, COUNT(DISTINCT Year) AS Editions_Won_Gold
FROM athlete_events
WHERE Medal = 'Gold'
GROUP BY NOC
ORDER BY Editions_Won_Gold DESC;

-- Q14: Medal Distribution by Sport
SELECT Sport, COUNT(Medal) AS Total_Medals
FROM athlete_events
WHERE Medal IS NOT NULL
GROUP BY Sport
ORDER BY Total_Medals DESC;

-- Q15: Medal Count by Country
SELECT NOC, COUNT(Medal) AS Medal_Count
FROM athlete_events
WHERE Medal IS NOT NULL
GROUP BY NOC
ORDER BY Medal_Count DESC;

-- Q16: Participating Countries per Year
SELECT Year, COUNT(DISTINCT NOC) AS Participating_Countries
FROM athlete_events
GROUP BY Year
ORDER BY Year;

-- Q17: Medal Distribution by Region
SELECT nr.region, COUNT(ae.Medal) AS Total_Medals
FROM athlete_events ae
JOIN noc_regions nr ON ae.NOC = nr.NOC
WHERE ae.Medal IS NOT NULL
GROUP BY nr.region
ORDER BY Total_Medals DESC;

-- Q18: Region-Sport Medal Impact
SELECT nr.region, ae.Sport, COUNT(ae.Medal) AS Medal_Count
FROM athlete_events ae
JOIN noc_regions nr ON ae.NOC = nr.NOC
WHERE ae.Medal IS NOT NULL
GROUP BY nr.region, ae.Sport
ORDER BY Medal_Count DESC;
