-- You are hired as a database administrator to build the MovieFlix database using mysql
drop database if exists movieflix;
create database movieflix;
use movieflix;

-- drop database movieflix;

create table users ( id int primary key auto_increment, 
name varchar(100) not null, 
email varchar(100) unique not null, 
password varchar(100) not null, 
created_at timestamp default current_timestamp
);
desc users;


insert into users (name, email, password) 
values 
('rahul', 'rahul@gmail.com', 'rahul123'), 
('priya', 'priya@gmail.com', 'priya123'), 
('amit', 'amit@gmail.com', 'amit123'), 
('neha', 'neha@gmail.com', 'neha123'), 
('rohit', 'rohit@gmail.com', 'rohit123'), 
('simran', 'simran@gmail.com', 'simran123'), 
('karan', 'karan@gmail.com', 'karan123'), 
('pooja', 'pooja@gmail.com', 'pooja123'), 
('akshay', 'akshay@gmail.com', 'akshay123'), 
('riya', 'riya@gmail.com', 'riya123'), 
('vishal', 'vishal@gmail.com', 'vishal123'), 
('anjali', 'anjali@gmail.com', 'anjali123'), 
('sneha', 'sneha@gmail.com', 'sneha123'), 
('manish', 'manish@gmail.com', 'manish123'), 
('isha', 'isha@gmail.com', 'isha123');
select * from users;


-- Database Tables
-- 1. Genre
-- - id
-- - name
-- - description
create table genre ( id int primary key auto_increment,
name varchar(50) not null, 
description varchar(255) 
);
desc genre;


insert into genre (name, description) 
values 
('action', 'high energy movies with fights and adventure'), 
('comedy', 'movies focused on humor and entertainment'), 
('drama', 'emotional and story based movies'), 
('horror', 'movies based on fear and suspense'), 
('romance', 'movies based on love and relationships'), 
('thriller', 'movies with suspense and unexpected events'), 
('sci-fi', 'movies based on science and futuristic concepts'), 
('fantasy', 'movies involving magical and imaginary worlds'), 
('crime', 'movies based on crime and investigation'), 
('mystery', 'movies involving mystery and investigation'), 
('animation', 'animated movies for entertainment'), 
('adventure', 'movies based on exploration and adventure'), 
('documentary', 'movies based on real events and information'), 
('historical', 'movies based on historical events'), 
('musical', 'movies focused on music and performances');

select * from genre;


-- 2. Movie, id,title,description,release_date,duration,genre_id,rating,language,is_premium,created_at

create table movie ( id int primary key auto_increment, 
title varchar(150) not null, 
description text, release_date date, duration int, genre_id int, 
rating decimal(3,1), language varchar(50), is_premium boolean default false, 
created_at timestamp default current_timestamp, 
foreign key (genre_id) references genre(id) 
);

desc movie;



insert into movie (title, description, release_date, duration, genre_id, rating, language, is_premium) 
values 
('inception', 'a thief enters dreams to steal and plant ideas', '2010-07-16', 148, 6, 8.8, 'english', true), 
('the dark knight', 'a hero fights against a dangerous criminal', '2008-07-18', 152, 1, 9.0, 'english', true), 
('3 idiots', 'three friends experience college life and friendship', '2009-12-25', 170, 2, 8.4, 'hindi', false), 
('dangal', 'a father trains his daughters to become wrestlers', '2016-12-23', 161, 3, 8.3, 'hindi', false), 
('interstellar', 'a team travels through space to find a new home', '2014-11-07', 169, 7, 8.7, 'english', true), 
('zindagi na milegi dobara', 'three friends go on an unforgettable road trip', '2011-07-15', 155, 12, 8.2, 'hindi', false), 
('stree', 'a mysterious woman appears in a small town', '2018-08-31', 128, 4, 7.5, 'hindi', false), 
('drishyam', 'a family tries to protect itself from a crime investigation', '2015-07-31', 163, 9, 8.2, 'hindi', true), 
('avengers endgame', 'heroes fight to save the universe', '2019-04-26', 181, 1, 8.4, 'english', true), 
('the conjuring', 'a family experiences supernatural events', '2013-07-19', 112, 4, 7.5, 'english', true), 
('dilwale dulhania le jayenge', 'a love story between two young people', '1995-10-20', 181, 5, 8.1, 'hindi', false), 
('lagaan', 'a village challenges a cricket team under british rule', '2001-06-15', 224, 14, 8.1, 'hindi', false), 
('pk', 'an alien tries to understand human society', '2014-12-19', 153, 7, 8.1, 'hindi', false), 
('andhadhun', 'a musician becomes involved in a mysterious crime', '2018-10-05', 139, 10, 8.2, 'hindi', true), 
('jurassic park', 'scientists create a park filled with dinosaurs', '1993-06-11', 127, 7, 8.2, 'english', true);

select * from movie;



-- 3. SubscriptionPlan,id,name,price,duration_days,max_devices

create table subscriptionplan ( id int primary key auto_increment, 
name varchar(50) not null, 
price decimal(10,2), 
duration_days int, max_devices int 
);

desc subscriptionplan;



insert into subscriptionplan (name, price, duration_days, max_devices) 
values 
('mobile', 99.00, 30, 1), 
('basic', 199.00, 30, 1), 
('standard', 399.00, 30, 2), 
('premium', 599.00, 30, 4), 
('mobile_3_month', 249.00, 90, 1), 
('basic_3_month', 499.00, 90, 1), 
('standard_3_month', 999.00, 90, 2), 
('premium_3_month', 1499.00, 90, 4), 
('basic_6_month', 899.00, 180, 1), 
('standard_6_month', 1799.00, 180, 2), 
('premium_6_month', 2699.00, 180, 4), 
('basic_yearly', 1999.00, 365, 1), 
('standard_yearly', 3999.00, 365, 2), 
('premium_yearly', 5999.00, 365, 4), 
('family_yearly', 6999.00, 365, 6);

select * from subscriptionplan;


-- 4. UserSubscription,id,user_id,plan_id,start_date,end_date,status

create table usersubscription ( id int primary key auto_increment, 
user_id int, plan_id int, 
start_date date, 
end_date date, 
status varchar(20), 
foreign key (user_id) references users(id), 
foreign key (plan_id) references subscriptionplan(id) 
);

desc usersubscription;
insert into usersubscription (user_id, plan_id, start_date, end_date, status) 
values 
(1, 4, '2026-07-01', '2027-06-30', 'active'), 
(2, 3, '2026-07-10', '2026-08-09', 'active'), 
(3, 2, '2026-06-01', '2026-06-30', 'expired'), 
(4, 1, '2026-07-15', '2026-08-14', 'active'), 
(5, 4, '2026-06-01', '2026-06-30', 'expired'), 
(6, 8, '2026-07-20', '2026-10-17', 'active'), 
(7, 7, '2026-06-15', '2026-09-12', 'active'), 
(8, 5, '2026-07-01', '2026-09-28', 'active'), 
(9, 11, '2026-07-01', '2027-01-01', 'active'), 
(10, 6, '2026-05-01', '2026-07-29', 'expired'), 
(11, 12, '2026-01-01', '2026-12-31', 'active'), 
(12, 13, '2026-03-01', '2027-02-28', 'active'), 
(13, 14, '2026-01-01', '2026-12-31', 'active'), 
(14, 9, '2026-07-01', '2026-12-27', 'active'), 
(15, 10, '2026-02-01', '2026-07-31', 'expired');

select * from usersubscription;


-- 5. Watchlist,id,user_id,movie_id,added_at

create table watchlist ( id int primary key auto_increment, 
user_id int, movie_id int, 
added_at timestamp default current_timestamp, 
foreign key (user_id) references users(id), 
foreign key (movie_id) references movie(id) 
);

desc watchlist;


insert into watchlist (user_id, movie_id) 
values 
(1, 1), 
(2, 2), 
(3, 3), 
(4, 4), 
(5, 5), 
(6, 6), 
(7, 7), 
(8, 8), 
(9, 9), 
(10, 10), 
(11, 11), 
(12, 12), 
(13, 13), 
(14, 14), 
(15, 15);

select * from watchlist;


-- 6. Review,id,user_id,movie_id,rating,comment,created_at

create table review ( id int primary key auto_increment, 
user_id int, 
movie_id int, 
rating decimal(2,1), 
comment varchar(500), 
created_at timestamp default current_timestamp, 
foreign key (user_id) references users(id), 
foreign key (movie_id) references movie(id) 
);
desc review;


insert into review (user_id, movie_id, rating, comment) 
values 
(1, 1, 9.0, 'amazing story and direction'), 
(2, 2, 9.5, 'excellent action movie'), 
(3, 3, 8.5, 'funny and emotional'), 
(4, 4, 8.0, 'inspiring movie'), 
(5, 5, 9.0, 'great science fiction movie'), 
(6, 6, 8.5, 'beautiful friendship story'), 
(7, 7, 7.5, 'interesting horror comedy'), 
(8, 8, 8.5, 'great suspense and story'), 
(9, 9, 9.0, 'excellent superhero movie'), 
(10, 10, 7.5, 'good horror movie'), 
(11, 11, 8.5, 'classic romantic movie'), 
(12, 12, 8.0, 'great historical story'), 
(13, 13, 8.5, 'funny and meaningful'), 
(14, 14, 8.5, 'excellent mystery movie'), 
(15, 15, 8.0, 'great adventure movie');

select * from review;



-- Write queries for : Filtering:,movies?genre=Action

select m.* from movie m join genre g on m.genre_id = g.id where g.name = 'action';

-- Search:
-- movies?name=inception

select * from movie where title like '%inception%';

-- Sorting:
-- movies?ordering=rating

select * from movie order by rating desc;



-- Premium movies require active subscription.

select m.* from movie m where m.is_premium = true and exists ( select 1 from usersubscription us where us.user_id = 1 and 
us.status = 'active' and curdate() between us.start_date and us.end_date );

-- Advanced APIs
-- 1. Movie Recommendation(based on genres enjoyed previously)

-- Recommends top-rated movies from genres the user rated 8+ (example: user_id = 2),
-- excluding movies the user has already reviewed.
select m.id, m.title, g.name as genre, m.rating
from movie m
join genre g on m.genre_id = g.id
where m.genre_id in (
    select m2.genre_id
    from review r
    join movie m2 on r.movie_id = m2.id
    where r.user_id = 2 and r.rating >= 8
)
and m.id not in (select movie_id from review where user_id = 2)
order by m.rating desc
limit 5;

-- 2. Trending Movies
-- Based on release date order by rating

select * from movie order by release_date desc, rating desc;


-- Bonus Features • Like / Dislike movies

create table movie_reaction ( id int primary key auto_increment, 
user_id int, 
movie_id int, 
reaction varchar(10), 
created_at timestamp default current_timestamp, 
foreign key (user_id) references users(id), 
foreign key (movie_id) references movie(id), 
unique(user_id, movie_id) );

desc movie_reaction;




insert into movie_reaction (user_id, movie_id, reaction) 
values 
(1, 1, 'like'), 
(2, 2, 'like'), 
(3, 3, 'like'), 
(4, 4, 'like'), 
(5, 5, 'dislike'), 
(6, 6, 'like'), 
(7, 7, 'dislike'), 
(8, 8, 'like'), 
(9, 9, 'like'), 
(10, 10, 'dislike'), 
(11, 11, 'like'), 
(12, 12, 'like'), 
(13, 13, 'like'), 
(14, 14, 'like'), 
(15, 15, 'dislike');

select * from movie_reaction;

select m.title, sum(case when mr.reaction = 'like' then 1 else 0 end) as likes, 
sum(case when mr.reaction = 'dislike' then 1 else 0 end) as dislikes from movie m left join movie_reaction mr on m.id = mr.movie_id group by m.id, m.title;






