create table users (
    user_id   serial primary key,
    username  varchar(50) unique not null,
    email     varchar(100) unique not null,
    full_name varchar(100),
    bio       text,
    created_at timestamp default now()
);


Create table posts(
post_id serial primary key,
user_id int not null,
contents text not null,
image_url text,
created_at timestamp default now(),
constraint fk_posts_user
	foreign key (user_id)
	references users(user_id)
	on delete cascade
);

create table likes(
like_id serial primary key,
user_id int not null,
post_id int not null,
liked_at timestamp default now(),
constraint fk_likes_user
	foreign key (user_id)
	references users(user_id)
	on delete cascade,
constraint fk_likes_post
	foreign key (post_id)
	references posts(post_id)
	on delete cascade,
constraint unq_like_user_post
	unique(user_id,post_id)
);

create table comments (
    comment_id   serial primary key,
    post_id      int not null,
    user_id      int not null,
    comment_text text not null,
    commented_at timestamp default now(),
    constraint fk_comments_post
        foreign key (post_id)
        references posts(post_id)
        on delete cascade,
    constraint fk_comments_user
        foreign key (user_id)
        references users(user_id)
        on delete cascade
);

CREATE TABLE follows (
    follower_id  INT NOT NULL,
    following_id INT NOT NULL,
    followed_at  TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_follows_follower
        FOREIGN KEY (follower_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_follows_following
        FOREIGN KEY (following_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,
    CONSTRAINT pk_follows
        PRIMARY KEY (follower_id, following_id), 
    CONSTRAINT chk_no_self_follow
        CHECK (follower_id <> following_id)       
);



CREATE TABLE post_hashtags (
    post_id    INT NOT NULL,
    hashtag_id INT NOT NULL,
    CONSTRAINT fk_ph_post
        FOREIGN KEY (post_id)
        REFERENCES posts(post_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_ph_hashtag
        FOREIGN KEY (hashtag_id)
        REFERENCES hashtags(hashtag_id)
        ON DELETE CASCADE,
    CONSTRAINT pk_post_hashtags
        PRIMARY KEY (post_id, hashtag_id)
);

CREATE TABLE messages (
    message_id   SERIAL PRIMARY KEY,
    sender_id    INT NOT NULL,
    receiver_id  INT NOT NULL,
    message_text TEXT NOT NULL,
    sent_at      TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_messages_sender
        FOREIGN KEY (sender_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,
	CONSTRAINT fk_messages_receiver
        FOREIGN KEY (receiver_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
);