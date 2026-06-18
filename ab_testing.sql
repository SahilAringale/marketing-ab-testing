-- ================================================
-- Project  : Marketing A/B Testing Analysis
-- Tool     : MySQL
-- Dataset  : Marketing AB Testing Dataset (Kaggle)
-- Rows     : 588,101
-- Date     : June 2026
-- ================================================
CREATE DATABASE abtesting;
USE abtesting;

-- ================================================
-- Data Import
-- Loaded marketing_AB.csv into the marketing table using LOAD DATA INFILE
-- (faster and more reliable than the GUI import wizard for 500k+ rows)
-- ================================================
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/marketing_AB.csv'
INTO TABLE abtesting.marketing
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- ================================================
-- Q.1] Users in Each Test Group
-- Business Question: How many users saw the ad vs the PSA (control)?
-- ================================================
SELECT 
    `test group`,
    COUNT(*) AS total_users
FROM abtesting.marketing
GROUP BY `test group`;

-- ================================================
-- Q.2] Overall Conversion Rate
-- Business Question: What is the overall conversion rate across all users?
-- ================================================
SELECT 
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted
FROM abtesting.marketing;

-- ================================================
-- Q.3] Conversion Rate by Group
-- Business Question: Which group converted more — ad or PSA?
-- ================================================
SELECT 
    `test group`,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted
FROM abtesting.marketing
GROUP BY `test group`;

-- ================================================
-- Q.4] Conversion Rate Difference Between Groups
-- Business Question: What is the conversion rate difference between ad and psa?
-- ================================================
SELECT 
    (SELECT SUM(converted = 'True') * 100.0 / COUNT(*) 
     FROM abtesting.marketing 
     WHERE `test group` = 'ad') AS ad_conversion_rate,

    (SELECT SUM(converted = 'True') * 100.0 / COUNT(*) 
     FROM abtesting.marketing 
     WHERE `test group` = 'psa') AS psa_conversion_rate,

    (SELECT SUM(converted = 'True') * 100.0 / COUNT(*) 
     FROM abtesting.marketing 
     WHERE `test group` = 'ad') 
    -
    (SELECT SUM(converted = 'True') * 100.0 / COUNT(*) 
     FROM abtesting.marketing 
     WHERE `test group` = 'psa') AS rate_difference;

-- ================================================
-- Q.5] Conversion Rate by Day of Week
-- Business Question: Which day of the week had the highest conversions?
-- ================================================
SELECT 
    `most ads day`,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
GROUP BY `most ads day`
ORDER BY conversion_rate_pct DESC;

-- ================================================
-- Q.6] Conversion Rate by Hour of Day
-- Business Question: Which hour of the day had the highest conversions?
-- ================================================
SELECT 
    `most ads hour`,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
GROUP BY `most ads hour`
ORDER BY `most ads hour` ASC;

-- ================================================
-- Q.7] Conversion Rate by Ad Exposure (Total Ads Seen)
-- Business Question: How does the number of ads shown affect conversion?
-- ================================================
SELECT 
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
WHERE `total ads` BETWEEN 1 AND 10;

SELECT 
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
WHERE `total ads` BETWEEN 11 AND 50;

SELECT 
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
WHERE `total ads` > 50;

-- ================================================
-- Master Export Query
-- Combines all results above into a single table for Excel dashboard import
-- ================================================
SELECT 
    'Group' AS category,
    `test group` AS label,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
GROUP BY `test group`

UNION ALL

SELECT 
    'Day' AS category,
    `most ads day` AS label,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
GROUP BY `most ads day`

UNION ALL

SELECT 
    'Hour' AS category,
    CAST(`most ads hour` AS CHAR) AS label,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
GROUP BY `most ads hour`

UNION ALL

SELECT 
    'Ad Volume' AS category,
    CASE 
        WHEN `total ads` BETWEEN 1 AND 10 THEN '1-10 ads'
        WHEN `total ads` BETWEEN 11 AND 50 THEN '11-50 ads'
        WHEN `total ads` > 50 THEN '50+ ads'
        ELSE 'No ads'
    END AS label,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing
GROUP BY label

UNION ALL

SELECT 
    'Overall' AS category,
    'All Users' AS label,
    COUNT(*) AS total_users,
    SUM(converted = 'True') AS total_converted,
    SUM(converted = 'True') * 100.0 / COUNT(*) AS conversion_rate_pct
FROM abtesting.marketing

ORDER BY category, label;