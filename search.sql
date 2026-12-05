-- 1 provide a query showing info about annapurna 1
SELECT *
FROM peaks
WHERE peakid = 'ANN1'
-- 2 provide a query showing all peaks above 8000 meters
SELECT *
FROM peaks
WHERE heightm > 8000
-- 3 provide a query showing all expeditions on annapurna 2
SELECT *
FROM exped
WHERE peakid = 'ANN2'
-- 4 provide a query showing sponsors
SELECT COUNT(*), year, sponsor
FROM exped
GROUP BY sponsor
LIMIT 10
-- 5 provide a query showing the number of expeditions bewtween 1950 and 1960
SELECT COUNT(*)
FROM exped
WHERE year BETWEEN '1950' AND '1960'
-- 6 provide a query showing what countries have climbed or tried to climb a mountain in the nepal himalayas
SELECT COUNT(*), nation
FROM exped
GROUP BY nation
ORDER BY COUNT(*) DESC
-- 7 provide a query showing how many expeditions were Abandoned
SELECT COUNT(*), year,  termnote
FROM exped
GROUP BY termnote
ORDER BY COUNT(*) DESC
-- 8 provide a query showing the countries that have the most first summits
SELECT COUNT(*), pcountry
FROM peaks
GROUP BY pcountry
ORDER BY COUNT(*) DESC
LIMIT 10
-- 9 provide a query how many people have climbed annapurna 1 or tried too
SELECT COUNT(*) AS annpurna_1_climbers
FROM members
WHERE peakid = 'ANN1'
-- 10 provide a query showing who is the oldest person to climb a mountain in the nepal himalayas
SELECT *,  MAX(calcage)
FROM members
-- 11 provide a query showing the number of female climbers
SELECT COUNT(*) AS female_climbers
FROM members 
WHERE sex = 'F'
-- 12 provide a query showing the average height of mountains in the nepal himalayas
SELECT  AVG(heightm)
FROM peaks
-- 13 provide a query showing the number climbers by country
SELECT COUNT(*), citizen
FROM members
GROUP BY citizen
ORDER BY COUNT(*) DESC
-- 14 provide a query shwoing what routes expeditions took
SELECT DISTINCT m.expid, route1
FROM exped
JOIN members m
ON exped.expid = m.expid
LIMIT 10
-- 15 provide a query showing how long people were climbing
SELECT DISTINCT  m.expid, bcdate, smtdate
FROM exped
JOIN members m
ON exped.expid = m.expid
LIMIT 10
-- 16 provide a query showing the sponsor, leader name, peak name, and what route an expedition took
SELECT DISTINCT p.peakid, pkname, expid, sponsor, route1, leaders
FROM exped
JOIN peaks p
ON exped.peakid = p.peakid
LIMIT 5
OFFSET 165
-- 17 provide a query showing the first woman to climb mount everst junko tabei
SELECT *
FROM members
WHERE fname = 'Junko