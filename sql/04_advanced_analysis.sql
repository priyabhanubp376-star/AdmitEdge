
USE admitedge;

-- 1. Overall Rank Summary
SELECT
    MIN(`Closing Rank`) AS minimum_rank,
    MAX(`Closing Rank`) AS maximum_rank,
    ROUND(AVG(`Closing Rank`), 2) AS average_rank,
    COUNT(*) AS total_records
FROM josaa_2025_round5;

-- 2. Median Closing Rank
WITH ranked_data AS (
    SELECT
        `Closing Rank`,
        ROW_NUMBER() OVER (
            ORDER BY `Closing Rank`
        ) AS row_num,
        COUNT(*) OVER () AS total_rows
    FROM josaa_2025_round5
)
SELECT AVG(`Closing Rank`) AS median_closing_rank
FROM ranked_data
WHERE row_num IN (
    FLOOR((total_rows + 1) / 2),
    FLOOR((total_rows + 2) / 2)
);

-- 3. Highest Rank Gap
SELECT
    Institute,
    `Academic Program Name`,
    `Seat Type`,
    Quota,
    `Opening Rank`,
    `Closing Rank`,
    (`Closing Rank` - `Opening Rank`) AS rank_gap
FROM josaa_2025_round5
ORDER BY rank_gap DESC
LIMIT 10;

