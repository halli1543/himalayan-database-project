-- 1 provide a query showing info about annapurna 1
SELECT pkname, heightm, heightf, location, psmtdate, pyear, psmtdate, pcountry,
psummiters
FROM peaks
WHERE peakid = 'ANN1'
-- 2 provide a query showing all peaks above 8000 meters
SELECT pkname, heightm, CAST(pyear AS INT) AS first_ascent
FROM peaks
WHERE heightm > 8000
ORDER BY heightm DESC;
-- 3 provide a query showing all expeditions on annapurna 2
SELECT *
FROM exped
WHERE peakid = 'ANN2'
-- 4 provide a query showing sponsors
-- Systir mín bjó til þennan kóða.
SELECT sponsor, COUNT(*) AS expeditions
FROM exped
WHERE sponsor IS NOT NULL AND sponsor <> ''
GROUP BY sponsor
ORDER BY expeditions DESC
LIMIT 10;

SELECT COUNT(*), year, sponsor
FROM exped
GROUP BY sponsor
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

-- Systir mín bjó til þennan kóða.
SELECT termreason, termnote, COUNT(*) AS expeditions
FROM exped
WHERE termreason > 3
GROUP BY termreason
ORDER BY expeditions DESC;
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
-- Systir mín bjó til þennan kóða.
SELECT fname, lname, citizen, calcage, peakid, msmtdate1
FROM members
WHERE msuccess = 1
ORDER BY calcage DESC
LIMIT 5;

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
LIMIT 10

--Systir mín bjó til þennan kóða.
SELECT nation, COUNT(*) AS expeditions
FROM exped
GROUP BY nation
ORDER BY expeditions DESC
LIMIT 10;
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
-- 17 provide a query showing the first woman to climb mount everst junko tabei
SELECT *
FROM members
WHERE fname = 'Junko'

-- Systir mín bjó til þennan kóða.
SELECT m.myear, p.pkname, leader, msuccess, msmtdate1
FROM members m
JOIN peaks p 
ON m.peakid = p.peakid
WHERE m.fname = 'Junko' AND m.lname = 'Tabei'
ORDER BY m.myear;