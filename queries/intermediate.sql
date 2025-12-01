-- BUSINESS QUESTION:
-- Which users receive the highest total engagement (likes + comments)?

-- INSIGHT:
-- Engagement is extremely concentrated — a tiny set of “star creators”
-- receive the majority of likes and comments across the platform.


with engagement as(
select
	p.user_id,count(distinct l.like_id) as likes_received,
	count(distinct c.comment_id) as comments_received
from posts p
left join likes l on p.post_id = l.post_id
left join coments c on p.post_id = c.post_id
group by p.user_id
)
select u.user_id,u.username,
coalesce(e.likes_received,0) as likes_received,
coalesce(e.comments_received,0) as comments_received,
(coalesce (e.likes_received,0)+ coalesce (e.comments_received,0))
as total_engagement
from users u
left join enagagement e on u.user_id = e.user_id
order by total_engagement desc
limit 20;

-- BUSINESS QUESTION:
-- Who are the top influencers by follower count?

-- INSIGHT:
-- Follower distribution is highly unequal — a small set of users dominates
-- the network and drives content visibility.


select u.user_id,u.username,count(f.follower_id) as follower_count
from users u
left join follows f on u.user_id = f.following_id
group by u.users_id,u.username
order by follower_count desc
limit 20;

-- BUSINESS QUESTION:
-- What is the average number of likes and comments per post?

-- INSIGHT:
-- Likes far exceed comments, meaning most users prefer quick reactions
-- instead of deep discussion — comments reflect deeper engagement.


select 
avg(like_count) as avg_likes_per_post,
avg(comment_count) as avg_comments_per_post
from(
select p.post_id,
count(distinct l.like_id) as like_count,
count(distinct c.comment_id) as comment_count
from posts p
left join likes l on p.post_id = l.post_id
left join coments c on p.post_id = c.post_id
group by p.post_id
) t;

-- BUSINESS QUESTION:
-- How are users distributed based on how many posts they create?

-- INSIGHT:
-- Most users publish 1–5 posts, while a very small minority post 20+ times.
-- Heavy creators sustain the majority of the platform’s content supply.


with post_counts as (select user_id,
count(*) as post_count from posts
group by user_id)
select * from (
select
case
when post_count is null then '0 posts'
when post_count between 1 and 5 then '1-5 posts'
when post_count between 6 and 20 then '6-20 posts'
else '20+ posts'
end as posting_band,
count(*) as users_in_band
from users u
left join post_counts p on u.user_id = p.user_id
group by posting_band
) as t
order  by 
case posting_band
when '0 posts' then 1
when '1-5 posts' then 2
when '6-20 posts' then 3
else 4
end;

-- BUSINESS QUESTION:
-- Who follows many users but has very few followers?

-- INSIGHT:
-- These users are strong consumers of content rather than creators —
-- they increase impressions but do not attract attention.

with deg as (
select u.user_id,u.username,
count(distinct f1.following_id) as following_count,
count(distinct f2.follower_id) as followers_count
from users u
left join follows f1 on u.user_id = f1.follower_id
left join follows f2 on u.user_id = f2.following_id
group by u.user_id,u.username
)
select *
from deg
where following_count >= 50 and followers_count < 10
order  by following_count desc;

-- BUSINESS QUESTION:
-- Which user pairs follow each other (mutual followers)?

-- INSIGHT:
-- Mutual relationships form social cores — friend loops and small community clusters.


select 
least (f1.follower_id,following_id) as user_a,
greatest (f1.follower_id,f1.following_id) as user_b
from follows f1
join follows f2
on f1.follower_id = f2.following_id
and f1.following_id = f2.follower_id
group by 
least (f1.follower_id,f1.following_id),
greatest (f1.follower_id,f1.following_id);

-- BUSINESS QUESTION:
-- Which posts receive no likes and no comments?

-- INSIGHT:
-- A surprising share of posts get zero reaction — evidence of distribution
-- failure or poor content–audience match.


select p.post_id,p.user_id,p.contents
from posts p
left join likes l on p.post_id = l.post_id
left join coments c on p.post_id = c.post_id
where l.like_id is null and comment_id is null ;

-- BUSINESS QUESTION:
-- How many users are active per day (posting, liking, or commenting)?

-- INSIGHT:
-- Daily usage indicates returning users and habit-forming platform behavior.


with actions as (
select user_id,date(created_at) as day from posts
union 
select user_id,date(liked_at) as day from likes
union
select user_id,date(commented_at) as day from coments
)
select day,count(distinct user_id) as active_users
from actions
group by day
order by day;

-- BUSINESS QUESTION:
-- How many new users register each month?

-- INSIGHT:
-- The curve shows whether user acquisition is accelerating, stable, or declining over time.


select date_trunc('month',created_at)as month,
count(*)as new_users
from users
group by month
order by month;

-- BUSINESS QUESTION:
-- What is the average engagement (likes + comments received) per user?

-- INSIGHT:
-- Averages conceal inequality: a few creators absorb massive attention,
-- while most users receive very little.

with per_user as(
select 
p.user_id,count(distinct l.like_id) as likes_received,
count(distinct c.comment_id) as comments_received
from posts p
left join likes l on p.post_id = l.post_id
left join coments c on p.post_id = c.post_id
group by p.user_id
)
select 
avg(likes_received) as avg_likes_per_user
avg(comments_received) as avg_comments_per_user
avg(likes_received + comments_received) as avg_engagement_per_user
from per_user;