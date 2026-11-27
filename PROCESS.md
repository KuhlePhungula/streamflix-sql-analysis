## Process Journal

## Setup
**Platform:** sqliteonline.com (SQLite)
**Repo:** Created 'streamflix=sql=analysis', then added the five files, one (streamflix_setup.sql) of which was uploaded via Github's 'Upload Files'
**Database check:** Cross-checked if everything from the 'streamflix_setup.sql' file uploaded successfully on the sqliteonline database.
**What I noticed in the data:** at first glance, there were missing values such as blank ages for example, and incosistent capitalization.


## Analysis
## How I built each section

Section A, Foundations (Q1 to Q4). Simple filtering with WHERE, IS NULL for missing ages, and SUM for revenue on active users only (is_active = 1). For Q4, I used COUNT(rating) alongside COUNT(*) so the query itself shows how many ratings were counted (9) and how many shows were skipped because of NULL (1). AVG ignores NULL values automatically, so this made the skipped show visible instead of hidden.

Section B, Grouping (Q5 to Q8). GROUP BY for counts and averages per plan, genre and device. For Q7 I used HAVING COUNT(*) > 2, because the filter applies to the grouped result and WHERE can't do that.

Section C, JOINs (Q9 to Q14).

- Q9 joins all three tables, Q10 to Q13 join two at a time and group the results.
- In the grouped queries I grouped by the ID as well as the name (for example shows.show_id, shows.title) so that two different rows with the same name could never be merged together.
- For Q12 (views per plan) I started from users and used a LEFT JOIN to views, so every plan appears even if its users had no views.
- Q14 uses a LEFT JOIN with WHERE views.view_id IS NULL to find users with no matching view.

Section D, Deeper analysis (Q15 to Q18).

- Q15 uses a subquery to calculate the average price first, then compares each user against it.
- Q16 uses CASE inside SUM to count cancelled users, then divides by the total users on each plan to get a churn percentage.
- Q17 uses LOWER(country) in both the SELECT and the GROUP BY so the two spellings of South Africa are counted as one.
- Q18 uses CASE to label each show. I kept ELSE 'Not rated yet' so that the one NULL rating falls into its own label rather than being dropped.