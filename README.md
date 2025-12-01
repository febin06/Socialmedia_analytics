###### **Social Media SQL Analytics — Data Insights Using PostgreSQL**



This project performs complete SQL-based analytics on a synthetic social media platform database using PostgreSQL.

It demonstrates how SQL can be used not just to retrieve data, but to extract real business insights about user behavior, engagement, and platform growth.





###### **Repository Structure**



Social-Media-Analytics/

│  README.md

├─ Schema/Schema.sql

├─ Data/data.sql

└─ Queries/Basics.sql / Intermediate.sql / Advanced.sql



---



###### **Database Overview**



The dataset simulates a social media platform with the following relational tables:



| Table   | Description 

|---------|------------

| users   | registered users and profile info 

| posts   | user-generated content 

| likes   | post reactions 

| comments| conversation threads on posts 

| follows | social network connections 







###### **Project Objectives**



--> Analyze user behavior and activity  

--> Understand engagement distribution across users and posts  

--> Identify influencers and super-engagers  

--> Explore virality mechanisms and time-based trends  

--> Convert raw SQL outputs into \*business-oriented insights\*





###### **Insights Breakdown by Query Level**



**BASIC ANALYTICS — Platform Activity**



Focus: counts, frequency, growth trends 

&nbsp;

Main insights:

\- Most users post fewer than 5 times → platform relies on few active creators

\- Likes > comments → lightweight reactions dominate

\- 30%+ of users never posted → large passive audience

\- Posting spikes evenings/weekends → usage follows free-time cycles



Queries located in: Queries/Basics.sql





**INTERMEDIATE ANALYTICS — Social \& Engagement Patterns**



Focus: relationship between social graph and engagement

&nbsp; 

Main insights:

\- A small group captures most followers → visibility inequality

\- Comment activity drives higher like counts → conversation boosts reach

\- Many posts receive zero engagement → feed distribution + audience targeting issues



Queries located in: Queries/Intermediate.sql





**ADVANCED ANALYTICS — Virality, Influence \& Time Series**



Focus: percentile scoring, ranking, window functions

&nbsp; 

Main insights:

\- Top 10% of users generate the majority of engagement → Pareto effect

\- Time-to-first-like is short → platform strongly rewards fresh posts

\- Super-engagers (high likes + comments) are rare but critical to retention

\- Moving averages expose true activity trends beyond daily noise



Queries located in: Queries/Advanced.sql





###### **Tech Stack**



| Component     | Choice 

|---------------|----------

| Database      | PostgreSQL 

| Language      | SQL 

| Concepts Used | Joins, CTEs, Aggregations, Window Functions, Percentiles, Ranking, Moving Averages 





###### **How to Run This Project**



1\. Create a PostgreSQL database

2\. Execute Schema/Schema.sql (creates tables)

3\. Execute Data/data.sql (inserts synthetic dataset)

4\. Run any query from the Queries folder.





###### **Skills Demonstrated**



--> Database schema understanding

--> Analytical SQL (not just CRUD)

--> Business-oriented interpretation

--> Time-series and engagement pattern analysis

--> User segmentation and network analytics

--> Communication of insights in a report-friendly format





###### **Suggestions for Further Enhancements (Future Scope)**



**Feature	Purpose**



--> Power BI / Tableau dashboard   ->	Visual storytelling

--> Churn prediction model	   ->	Retention insights

--> A/B testing on engagement	   ->	Experimentation framework

--> Recommendation system	   ->	Personalized feed / follow suggestions





###### **Final Note**



This project represents SQL as a decision-making tool, not just a database querying language.

It focuses on insights that matter to real-world product teams: retention, engagement, growth, and content dynamics.







