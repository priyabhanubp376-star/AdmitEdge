
USE admitedge;

-- 1. IIT Bombay Computer Science Cutoff
SELECT
    Institute,
    `Academic Program Name`,
    Quota,
    `Seat Type`,
    Gender,
    `Opening Rank`,
    `Closing Rank`
FROM josaa_2025_round5
WHERE Institute = 'Indian Institute of Technology Bombay'
AND `Academic Program Name` LIKE '%Computer Science%'
ORDER BY Quota, `Seat Type`, Gender;

-- 2. Top 10 Competitive Programs
SELECT
    Institute,
    `Academic Program Name`,
    `Opening Rank`,
    `Closing Rank`
FROM josaa_2025_round5
WHERE Quota = 'AI'
AND `Seat Type` = 'OPEN'
AND Gender = 'Gender-Neutral'
ORDER BY `Closing Rank` ASC
LIMIT 10;

-- 3. Institute-wise CSE Comparison
SELECT
    Institute,
    `Opening Rank`,
    `Closing Rank`,
    (`Closing Rank` - `Opening Rank`) AS rank_gap
FROM josaa_2025_round5
WHERE Quota = 'AI'
AND `Seat Type` = 'OPEN'
AND Gender = 'Gender-Neutral'
AND `Academic Program Name` =
'Computer Science and Engineering (4 Years, Bachelor of Technology)'
ORDER BY `Closing Rank` ASC;
