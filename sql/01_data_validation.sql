
USE admitedge;

-- 1. Total records
SELECT COUNT(*) AS total_records
FROM josaa_2025_round5;

-- 2. Duplicate records check
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT CONCAT_WS('|',
        Institute,
        `Academic Program Name`,
        Quota,
        `Seat Type`,
        Gender,
        `Opening Rank`,
        `Closing Rank`
    )) AS unique_records
FROM josaa_2025_round5;

-- 3. Missing values check
SELECT
    COUNT(*) AS total_rows,
    SUM(`Academic Program Name` IS NULL) AS missing_program,
    SUM(Quota IS NULL) AS missing_quota,
    SUM(`Seat Type` IS NULL) AS missing_seat_type,
    SUM(Gender IS NULL) AS missing_gender,
    SUM(`Opening Rank` IS NULL) AS missing_opening_rank,
    SUM(`Closing Rank` IS NULL) AS missing_closing_rank
FROM josaa_2025_round5;