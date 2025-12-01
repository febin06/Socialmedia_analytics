insert into users(username,email,full_name,bio,created_at)
select
	'user_' || g as username,
	'user_' || g || '@example.com' as email,
	'user ' || g as full_name,
	'Bio of user' || g as bio,
	now()-(interval '1 day'*(random()*365))
from generate_series(1,1500) g:

insert into posts(user_id,contents,image_url,created_at)
select
	floor(random()*1500)+1 as user_id,
	'This is a post #' || g as contents,
	'https://picsum.photos/seed/' || g || '/400/400' as image_url,
	now()-(interval '1 hour' *(random()*2000))
from generate_series(1,20000) g;

insert into likes(user_id,post_id,liked_at)
select
	floor(random()*1500)+1 as user_id,
	floor(random()*20000)+1 as post_id,
	now()-(interval '1 hour'* (random()*365))
from generate_series(1,120000) g
on conflict do nothing;

insert into coments(post_id,user_id,comment_text,commented_at)
select 
	floor(random()*20000)+1 as post_id,
	floor(random()*1500)+1 as user_id,
	'This is comment #' || g as comment_text,
	now()-(interval '1 hour'*(random()*3000))
from generate_series(1,60000) g;

insert into messages(sender_id,receiver_id,message_text,sent_at)
select
	s as sender_id,
	r as receiver_id,
	'Message #' || g as message_text,
	now()-(interval '1 hour'*(random()*1000))
from (
	select
		g,
		floor(random()*1500)+1 as s,
		floor(random()*1500)+1 as r
	from generate_series(1,20000)g
)x
where s<>r;

insert into follows(follower_id,following_id,followed_at)
select
	follower,
	following,
	now()-(interval '1 day'*(random()*365))
from(
	select
		floor(random()*1500)+1 as follower,
		floor(random()*1500)+1 as following
	from generate_series(1,125000)
)x
where follower <> following
on conflict (follower_id,following_id) do nothing;

