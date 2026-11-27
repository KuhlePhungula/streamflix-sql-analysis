# StreamFlix Findings Report

**Analyst:** Kuhlekonke Phungula
**Data:** 12 subscribers, 10 shows, 25 viewing records (check 'analysis.sql', query numbers in brackets)

## Summary
StreamFlix's money comes mostly from Premium subscribers, who also watch the most and never cancel. The business's biggest problem is Standard (and to a lesser extent Basic), where people sign up, never watch anything, and leave. Drama is the content that drives viewing.

## 1. Revenue: where the money comes from

Active subscribers bring in R1,242 per month (Q3). Each plan has the same number of subscribers, 4 each (Q5), so the difference in revenue comes from price and from who stays.

- Premium: 4 subscribers, 4 active, R796 per month (64% of revenue)
- Basic: 4 subscribers, 3 active, R297 per month (24% of revenue)
- Standard: 4 subscribers, 1 active, R149 per month (12% of revenue)

Where the business is strongest: Premium, by a wide margin. Premium holds a third of subscribers but nearly two thirds of revenue.

The surprise is Standard. On paper it should be the second-biggest earner: 4 subscribers at R149 would be R596 a month. In reality it brings in only R149, because three of its four subscribers have cancelled.

Geographically, South Africa is the biggest market with 5 users (Q17), and 3 of the 4 Premium subscribers are South African.


## 2. Churn: who is leaving, and why it may be happening

Four of StreamFlix's 12 subscribers (33%) have cancelled. Churn is very uneven across plans (Q16):

Premium: 0% churn (0 of 4 cancelled)
Basic: 25% churn (1 of 4 cancelled)
Standard: 75% churn (3 of 4 cancelled)

Standard is losing subscribers fastest. If nobody had cancelled, StreamFlix would earn R1,788 a month. It earns R1,242, so churn has cost about R546 per month (31%) of potential revenue.

Q14 gives a strong clue about why. Three users have never watched a single show, and all three have cancelled: two Standard subscribers and one Basic subscriber. Put differently:

- 3 of the 4 people who cancelled never watched anything.
- The fourth (a Standard subscriber) watched only twice.
- All 8 active subscribers have watched at least twice.

The pattern is clear: people who don't start watching don't stay. 

I can't say from this data why they didn't watch (not finding anything they liked, not knowing what to watch, or just signing up and forgetting), but the problem looks like a failure to get people started rather than a problem with price alone.


## 3. Engagement: what content and which users drive viewing

Content: Drama dominates.

- Drama accounts for 654 of 1,139 minutes watched (57%) (Q10), even though it is only 4 of the 10 shows. It is also the only genre with more than 2 shows (Q7) and has the best average rating, 8.2 (Q6).
- The most-played show is Township Tales with 5 plays (Q11). The next most-watched shows are also Drama: The Last Goal and Lagos Nights, with 4 plays each.
- The four shows rated 8 or higher (Q18) account for 16 of the 25 views (64%). - Highly rated shows get watched.
- Comedy is the weak spot: the lowest average rating (6.8) and the fewest minutes (88 minutes, 8%).

Users: Premium subscribers watch the most.

- Premium subscribers made 14 of 25 views (Q12), against 6 for Basic and 5 for Standard.
- The top three most-engaged users (Q13) are Thabo Nkosi (200 minutes), Naledi Khumalo (195) and Zinhle Ndlovu (190). All three are Premium subscribers, and together they account for about half of all minutes watched.

Device note (Q8): Viewers on TV watch the longest per session (about 50 minutes on average) and mobile viewers the shortest (about 36 minutes).

What to promote: the top Drama titles, especially Township Tales, Lagos Nights and The Last Goal.
What to protect: the Premium subscribers who watch these shows and who generate most of the revenue.


## 4. Data quality: the messy country column

In Q17 the same country appears twice, as 'South Africa' and 'south africa'. Left alone, a simple grouping would split South Africa into groups of 4 and 1. That would make it look tied with Nigeria (4 users) when it is actually the largest market with 5 users, so a business that reads the raw numbers could under-invest in its best market.

It matters beyond this one chart. Inconsistent data leads to wrong totals, wrong rankings, and reports that nobody trusts.

What I would ask the data team to fix:

- Standardise country entry: use a drop-down list or a country lookup table with fixed codes (such as ZA, NG, KE) instead of free text.
- Reduce missing ages. 3 of 12 users (25%) have no age, which limits any analysis of who the customers are. Make it a required field at signup or capture it later.


## 5. Recommendation

Build a "get started" programme for every new Basic and Standard subscriber, centred on StreamFlix's top Drama titles.

In a new subscriber's first two weeks, recommend Township Tales, Lagos Nights and The Last Goal, and send a reminder to anyone who has not watched anything yet.

Why the data supports it:

- Every subscriber who never watched (Q14) has cancelled, and every active subscriber has watched.
- Churn is concentrated in Standard (75%) and Basic (25%), costing about R546 a month (Q16).
- Drama is the most-watched content (57% of minutes, Q10) and the most highly rated (Q6), so it is the safest place to point new customers.