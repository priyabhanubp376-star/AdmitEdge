
USE admitedge;

-- 1. Institute-wise Average Closing Rank
SELECT
    Institute,
    ROUND(AVG(`Closing Rank`), 2) AS avg_closing_rank
FROM josaa_2025_round5
GROUP BY Institute
ORDER BY avg_closing_rank ASC;

-- 2. Course-wise Average Closing Rank
SELECT
    `Academic Program Name`,
    ROUND(AVG(`Closing Rank`), 2) AS avg_closing_rank,
    COUNT(*) AS total_records
FROM josaa_2025_round5
GROUP BY `Academic Program Name`
ORDER BY avg_closing_rank ASC;

-- 3. Quota-wise Analysis
SELECT
    Quota,
    COUNT(*) AS total_records,
    ROUND(AVG(`Closing Rank`), 2) AS avg_closing_rank
FROM josaa_2025_round5
GROUP BY Quota
ORDER BY avg_closing_rank ASC;

-- 4. Seat Type Analysis
SELECT
    `Seat Type`,
    COUNT(*) AS total_records,
    ROUND(AVG(`Closing Rank`), 2) AS avg_closing_rank
FROM josaa_2025_round5
GROUP BY `Seat Type`
ORDER BY avg_closing_rank ASC;

-- 5. Gender-wise Analysis
SELECT
    Gender,
    COUNT(*) AS total_records,
    ROUND(AVG(`Closing Rank`), 2) AS avg_closing_rank
FROM josaa_2025_round5
GROUP BY Gender
ORDER BY avg_closing_rank ASC;
