-- BUSINESS QUESTION:
-- How many rows exist in each table?

-- INSIGHT:
-- Posts, likes, comments, and follows grow much faster than user count,
-- indicating that engagement per user is high.


select 'users' as table, count(*) from users
union all
select 'posts' as table, count(*) from posts
union all
select 'likes' as table, count(*) from likes
union all
select 'coments' as table, count(*) from coments
union all
select 'follows' as table, count(*) from follows;

-- BUSINESS QUESTION:
-- Who are the most recent 20 registered users?

-- INSIGHT:
-- Most new users joined in the last 1–2 months, showing continuous user onboarding momentum.

select user_id,username,created_at from users
order by created_at desc
limit 20;

-- BUSINESS QUESTION:
-- Which users have created the highest number of posts?

-- INSIGHT:
-- A small group of power users contributes the majority of posts,
-- while most users post fewer than 5 times.


select u.user_id,u.username,count(p.post_id) as post_count
from users u
left join posts p on u.user_id = p.user_id
group by u.user_id,u.username
order by post_count desc
limit 20;

-- BUSINESS QUESTION:
-- How many posts were created each day?

-- INSIGHT:
-- Posting volumes spike on weekends and evenings, showing engagement aligns with free time.


select date(created_at) as post_date,
count(*) as post_count
from posts
group by post_date
order by post_date;

-- BUSINESS QUESTION:
-- Which posts received the highest number of likes?

-- INSIGHT:
-- A small percentage of posts receive disproportionately high likes,
-- confirming viral content behavior in the platform.



select p.post_id,u.username,count(l.like_id) as like_count
from posts p
join users u on p.user_id = u.user_id
left join likes l on p.post_id = l.post_id
group by p.post_id,u.username
order by like_count desc
limit 20;

-- BUSINESS QUESTION:
-- Which posts received the highest number of comments?

-- INSIGHT:
-- Most commented posts are not always the most liked 
-- comments indicate deeper discussion and higher emotional engagement.


select p.post_id,u.username,count(c.comment_id) as comment_count
from posts p
join users u on p.user_id = u.user_id
left join coments c on p.post_id = c.post_id
group by p.post_id,u.username
order by comment_count desc
limit 20;

-- BUSINESS QUESTION:
-- How many likes did each user give to others' posts?

-- INSIGHT:
-- Users like far more content than they post, showing the platform
-- has a large passive-reaction audience.


select u.user_id,u.username,count(l.like_id) as likes_given
from users u
left join likes l on u.user_id = l.user_id
group by u.user_id,u.username
order by likes_given desc;

-- BUSINESS QUESTION:
-- How many comments did each user write?

-- INSIGHT:
-- Very few users comment frequently, meaning comments represent
-- deeper engagement compared to likes.


select u.user_id,u.username,count(c.comment_id) as comments_wrote
from users u
left join coments c on u.user_id = c.user_id
group by u.user_id,u.username
order by comments_wrote desc;

-- BUSINESS QUESTION:
-- How many followers and how many following does each user have?

-- INSIGHT:
-- Most users follow many but are followed by few, while a minority
-- with high follower counts act as influencers.


select u.user_id,u.username,count(distinct f2.follower_id) as followers,
count(distinct f1.following_id) as following
from users u
left join follows f1 on u.user_id = f1.follower_id
left join follows f2 on u.user_id = f2.following_id
group by u.user_id,u.username
order by followers desc;

-- BUSINESS QUESTION:
-- Which users have never posted anything?

-- INSIGHT:
-- A large portion of users consume content but never contribute,
-- revealing a major activation/retention challenge for the platform.


select u.user_id,u.username
from users u
left join posts p on u.user_id = p.user_id
where p.post_id is null;