-- 1 provide a query showing info about annapurna 1
SELECT * 
FROM peaks 
WHERE "PEAKID,C,4" = 'ANN1'
-- 2 provide a query showing all peaks above 8000 meters
SELECT * 
FROM peaks 
WHERE "HEIGHTM,N,4,0" > 8000  
-- 3 provide a query showing all expeditions on annapurna 2 
SELECT * 
FROM exped 
WHERE "PEAKID,C,4" = 'ANN2'
-- 4 provide a query showing sponsors
SELECT COUNT(*), "YEAR,C,4", "SPONSOR,C,70" 
FROM exped 
GROUP BY "SPONSOR,C,70"
LIMIT 10
-- 5 provide a query showing the number of expeditions bewtween 1950 and 1960
SELECT COUNT(*)
FROM exped 
WHERE "YEAR,C,4" BETWEEN '1950' AND '1960' 
-- 6 provide a query showing what countries have climbed or tried to climb a mountain in the nepal himalayas
SELECT COUNT(*), "NATION,C,20" 
FROM exped 
GROUP BY "NATION,C,20" 
ORDER BY COUNT(*) DESC
-- 7 provide a query showing how many expeditions were Abandoned 
SELECT COUNT(*), "YEAR,C,4",  "TERMNOTE,C,140"  
FROM exped 
GROUP BY "TERMNOTE,C,140" 
ORDER BY COUNT(*) DESC
-- 8 provide a query showing the countries that have the most first summits
SELECT COUNT(*),"PCOUNTRY,C,70" 
FROM peaks 
GROUP BY "PCOUNTRY,C,70"
ORDER BY COUNT(*) DESC 
LIMIT 10
-- 9 provide a query how many people have climbed annapurna 1 or tried too
SELECT COUNT(*) AS annpurna_1_climbers
FROM members  
WHERE "PEAKID,C,4" = 'ANN1'
-- 10 provide a query showing who is the oldest person to climb a mountain in the nepal himalayas
SELECT *,  MAX("CALCAGE,N,2,0") 
FROM members
-- 11 provide a query showing the number of female climbers
SELECT COUNT(*) AS female_climbers
FROM members 
WHERE "SEX,C,1" = 'F'
-- 12 provide a query showing the average height of mountains in the nepal himalayas
SELECT  AVG("HEIGHTM,N,4,0") 
FROM peaks
-- 13 provide a query showing the number climbers by country
SELECT COUNT(*), "CITIZEN,C,25" 
FROM members 
GROUP BY "CITIZEN,C,25" 
ORDER BY COUNT(*) DESC   
-- 14 provide a query shwoing what routes expeditions took
SELECT DISTINCT m."EXPID,C,9", "ROUTE1,C,55"
FROM exped
JOIN members m
ON exped."EXPID,C,9" = m."EXPID,C,9"
LIMIT 10
-- 15 provide a query showing how long people were climbing
SELECT DISTINCT  m."EXPID,C,9", "BCDATE,D", "SMTDATE,D"
FROM exped
JOIN members m
ON exped."EXPID,C,9" = m."EXPID,C,9"
LIMIT 10 
-- 16 provide a query showing the sponsor, leader name, peak name, and what route an expedition took
SELECT DISTINCT p."PEAKID,C,4", "PKNAME,C,70", "EXPID,C,9", "SPONSOR,C,70", "ROUTE1,C,55", "LEADERS,C,70"
FROM exped
JOIN peaks p 
ON exped."PEAKID,C,4" = p."PEAKID,C,4"
LIMIT 5
OFFSET 165
-- 17 provide a query showing the first woman to climb mount everst junko tabei
SELECT * 
FROM members
WHERE "FNAME,C,35" = 'Junko' 
