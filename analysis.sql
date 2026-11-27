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



-- =============================================
-- SECTION C: JOINs - Combining tables
-- =============================================

-- Q9: Each view shown with the user's name and the show's title
SELECT users.full_name, shows.title
FROM views
JOIN users ON views.user_id = users.user_id
JOIN shows ON views.show_id = shows.show_id;

-- Q10: Total minutes watched per genre
SELECT shows.genre, SUM(views.minutes_watched) AS total_minutes
FROM views
JOIN shows ON views.show_id = shows.show_id
GROUP BY shows.genre
ORDER BY total_minutes DESC;

-- Q11: The single most-watched show by the number of plays
SELECT shows.title, COUNT(views.view_id) AS total_plays
FROM views
JOIN shows ON views.show_id = shows.show_id
GROUP BY shows.show_id, shows.title
ORDER BY total_plays DESC
LIMIT 1;

--Q12: Number of views per plan
SELECT users.plan, COUNT(views.view_id) AS total_views
FROM users
LEFT JOIN views ON users.user_id = views.user_id
GROUP BY users.plan
ORDER BY total_views DESC;

-- Q13: The top 3 most-engaged users by total minutes watched, with their names
SELECT users.full_name, SUM(views.minutes_watched) AS total_minutes
FROM views
JOIN users ON views.user_id = users.user_id
GROUP BY users.user_id, users.full_name
ORDER BY total_minutes DESC
LIMIT 3;

-- Q14: Users who have never watched anything
SELECT users.full_name
FROM users
LEFT JOIN views ON users.user_id = views.user_id
WHERE views.view_id IS NULL;



-- =============================================
-- SECTION D: Depper analysis - Subqueries, CASE, data quality
-- =============================================

-- Q15: Users who pay more than the average monthly price
SELECT full_name, monthly_price
FROM users
WHERE monthly_price > (SELECT AVG(monthly_price) FROM users);

-- Q16: The churn RATE (% cancelled) for each plan, using CASE
SELECT plan,
ROUND(100.0 * sUM(CASE WHEN is_active = 0 THEN 1 ELSE 0 END) / COUNT(*), 1) AS churn_pct
FROM users
GROUP BY plan;

--Q17: Users per country
SELECT LOWER(country) AS country, COUNT(*) AS total_users
FROM users
GROUP BY LOWER(country)
ORDER BY total_users DESC;

-- Q18: Label each show 'Highly rated' (8+), 'Average' (<8) or 'Not rated yet' (NULL) using CASE
SELECT title, rating, CASE WHEN rating >= 8 THEN 'Highly rated' WHEN rating < 8 THEN 'Average' 
ELSE 'Not rated yet'
END AS rating_category
FROM shows;