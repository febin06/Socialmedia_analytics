-- BUSINESS QUESTION:
-- Who are the most influential users by follower count?

-- INSIGHT:
-- Follower counts follow a power-law distribution: a tiny group of users
-- at the top of follower_rank controls most reach and visibility.

with followers_ct as(
select u.user_id,u.username,count(f.follower_id) as followers
from users u
left join follows f on u.user_id = f.following_id
group by u.user_id,u.username
)
select user_id,username,followers,rank() over (order by followers desc) as follower_rank
from followers_ct
order by follower_rank
limit 50;

-- BUSINESS QUESTION:
-- How are posts distributed across engagement percentiles?

-- INSIGHT:
-- Most posts sit in low engagement percentiles, while a few posts form a
-- high-engagement tail; virality is rare and highly concentrated.


with eng as(
select p.post_id,count(distinct l.like_id) + count(distinct c.comment_id) as engagement
from posts p
left join likes l on p.post_id = l.post_id
left join coments c on p.post_id = c.post_id
group by p.post_id
)
select post_id,engagement,percent_rank() over (order by engagement) as engagement_percentile
from eng
order by engagement desc
limit 50;

-- BUSINESS QUESTION:
-- How does total content volume grow over time?

-- INSIGHT:
-- The cumulative_posts curve shows whether platform activity is accelerating,
-- stable, or stagnating across days.


with daily_posts as (
select date(created_at) as day,count(*) as posts
from posts
group by day
)
select day,posts,sum(posts) over (order by day) as cumulative_posts
from daily_posts
order by day;

-- BUSINESS QUESTION:
-- At what time of day do users post the most?

-- INSIGHT:
-- Posting is not uniform across 24 hours; clear peaks (typically evenings)
-- indicate the best time windows to publish for maximum reach.

select extract(hour from created_at) as hour_of_day,
count(*) as posts
from posts
group by hour_of_day
order by hour_of_day;

-- BUSINESS QUESTION:
-- What is the 7-day moving average of posts over time?

-- INSIGHT:
-- The 7-day moving average smooths daily noise and reveals the true
-- trend: whether platform activity is rising, stable, or declining.


with daily_posts as(
select date(created_at) as day,count(*) as posts
from posts
group by day)
select day, posts,avg(posts) over(order by day rows between 6 preceding and current now()) as posts_ma_7day
from daily_posts
order by day;

-- BUSINESS QUESTION:
-- How fast does each post receive its first like after being created?

-- INSIGHT:
-- A short minutes_to_first_like for most posts implies the feed/algorithm
-- heavily favors fresh content and user attention is very time-sensitive.


with first_like as (
select p.post_id,min(l.liked_at) as first_like_time
from posts p
join likes l on p.post_id = l.post_id
group by p.post_id
)
select p.post_id,p.created_at,f.first_like_time,
extract (epoch from (f.first_like_time - p.created_at))/60 as
minutes_to_first_like
from posts p
join first_like f on p.post_id = f.post_id
order by minutes_to_first_like;

-- BUSINESS QUESTION:
-- Which users are heavy engagers (like a lot AND comment a lot)?

-- INSIGHT:
-- These “super engagers” are a small but critical group that sustains
-- conversations and drives a large share of total interactions.

with likes_ct as (
select user_id, count(*) as likes_given
from likes
group by user_id),
comments_ct as (
select user_id, count(*) as comments_given
from comments
group by user_id)
select u.user_id, u.username, l.likes_given, c.comments_given
from users u
join likes_ct l    on u.user_id = l.user_id
join comments_ct c on u.user_id = c.user_id
WHERE l.likes_given > 100 and c.comments_given > 50
order by (l.likes_given + c.comments_given) desc;
