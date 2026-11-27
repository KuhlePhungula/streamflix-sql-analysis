# StreamFlix SQL Analysis

A SQL analysis of StreamFlix, a fictional streaming service. Acting as the data analyst, I investigated the company's database of subscribers, shows and viewing history to answer business questions about revenue, churn and engagement, handled messy and missing data along the way, and wrote up my conclusions as a business report.

**Name:** Kuhlekonke Phungula
**Cohort:** 2026 Jan Data Science Cohort, Melsoft Academy
**Project:** SQL Project 1
**Tool:** SQLite (via sqliteonline.com)

## The dataset

The database has three linked tables:

- **users** (12 rows): subscribers, with country, age, signup date, plan (Basic / Standard / Premium), monthly price, active or cancelled, and cancel date
- **shows** (10 rows): the catalogue, with title, genre, release year, rating and duration
- **views** (25 rows): who watched what, with user, show, date, minutes watched and device

views.user_id links to users, and views.show_id links to shows.

The data is deliberately messy: some ages are NULL, one show has no rating, and the country column spells South Africa two ways ('South Africa' and 'south africa').

## Repo contents
streamflix-sql-analysis/
|-- streamflix_setup.sql   # creates and fills the three tables
|-- analysis.sql           # all 18 queries, numbered and commented
|-- FINDINGS.md            # business analysis report
|-- PROCESS.md             # project journal
|-- README.md              # this file

## How to run it
1. Open sqliteonline.com (choose SQLite), or any SQLite tool such as DB Browser for SQLite.
2. Run all of streamflix_setup.sql to create and fill the tables. Check it worked with SELECT * FROM users; (you should see 12 rows).
3. Run the queries in analysis.sql, one at a time. Each is numbered (-- Q1 to -- Q18).
4. Read FINDINGS.md for what the results mean.

## Key findings
1. Premium subscribers carry the business. They are a third of subscribers but bring in about 64% of monthly revenue (R796 of R1,242), watch the most, and none have cancelled.
2. People who never start watching, leave. Standard churn is 75% and Basic 25%. All three users who never watched anything have cancelled, while every active subscriber has watched at least twice. Churn has cost roughly R546 a month, about 31% of potential revenue.
3. Drama drives viewing. It makes up 57% of all minutes watched, has the best average rating (8.2), and includes the three most-played shows (Township Tales, Lagos Nights and The Last Goal).

**Recommendation:** run a first-two-weeks onboarding programme for new Basic and Standard subscribers that points them to the top Drama titles and nudge anyone who hasn't watched yet. The full reasoning and data quality notes are in FINDINGS.md.

## Skills demonstrated
- Querying basics: SELECT, WHERE, ORDER BY, LIMIT, aggregate functions (SUM, AVG, COUNT)
- Grouping: GROUP BY and HAVING for per-group metrics
- JOINs: JOIN across three tables and LEFT JOIN to find missing records
- Subqueries: comparing rows against a calculated average
- CASE expressions: churn rate calculation and rating labels
- Data cleaning: handling NULL values and standardising messy text with LOWER()
- Analysis and communication: turning query results into business conclusions and a recommendation