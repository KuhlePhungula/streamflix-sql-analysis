-- ==================================================
-- SQL Project - StreamFlix Analytics: analysis.sql
-- Platform: sqliteonline.com (SQLite)
-- Name: Kuhlekonke Phungula
-- ==================================================


-- ==================================================
-- SECTION A: FOUNDATIONS (SELECT, WHERE, aggregates, NULLs)
-- ==================================================

-- Q1: All Premium user's names
SELECT full_name
FROM users
WHERE plan = 'Premium';

-- Q2: All users whose age is missing (IS NULL)
SELECT full_name
FROM users
WHERE age IS NULL;

-- Q3: StreamFlix's total monthly revenue from active users only
SELECT SUM(monthly_price) AS total_monthly_revenue
FROm users
WHERE is_active = 1;

-- Q4: The average show rating (1 show skipped due to NULL rating)
SELECT ROUND(AVG(rating), 1) AS average_show_rating,
COUNT(rating) AS shows_included,
COUNT(*) - COUNT(rating) AS shows_skipped_due_to_null_rating
FROM shows;



-- =============================================
-- SECTION B: GROUPING AND FILTERING GROUPS 
-- =============================================

-- Q5: Number of users on each plan
SELECT plan,
COUNT(*) AS number_of_users
FROM users
GROUP BY plan;

-- Q6: Average rating per genre (best to worst)
SELECT genre,
ROUND(AVG(rating), 1) AS average_rating
FROM shows
GROUP BY genre
ORDER BY average_rating DESC;

-- Q7: Only the genres that have more than 2 shows
SELECT genre,
COUNT(*) AS number_of_shows
FROM shows
GROUP BY genre
HAVING COUNT(*) > 2;

-- Q8: Average minutes watched per device (highest to lowest)
SELECT device,
ROUND(AVG(minutes_watched), 1) AS average_minutes
FROM views
GROUP BY device
ORDER BY average_minutes DESC;
