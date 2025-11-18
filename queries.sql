-- Real world queries, solving real world questions / requests. 

-- Request: We want to reward our top 5 oldest users.

SELECT * FROM users ORDER BY created_at LIMIT 5;

-- Request: What day of the week do most users sign up on?

SELECT DAYNAME(created_at) AS day_of_week, COUNT(*) AS num_of_registers FROM users GROUP BY day_of_week ORDER BY num_of_registers LIMIT 2; 

-- Request: Find the users who have never posted a photo (i.e. inactive users in a sense)

SELECT username AS inactive_users FROM users LEFT JOIN photos ON photos.user_id = users.id WHERE photos.id IS NULL; 

-- Request: Company - We are running a contest for the user who can get the most liked photo, we need you to find that user.

SELECT username, photo_id, photos.image_url, COUNT(*) AS total_likes FROM likes 
JOIN photos ON photos.id = likes.photo_id 
JOIN users ON users.id = photos.user_id 
GROUP BY photo_id 
ORDER BY total_likes 
DESC LIMIT 1;

-- Request: How many times does the AVG user post?

-- Excluding users with no posts
SELECT AVG(avg_posts_by_user) AS total_posts_avg FROM ( 
  SELECT user_id, COUNT(*) AS avg_posts_by_user FROM photos GROUP BY user_id 
  ) AS total_avg;

-- Including users with no posts
SELECT ( (SELECT COUNT(*) FROM photos) / (SELECT COUNT(*) FROM users)) AS total_posts_avg;

-- Request: What are the top 5 most popular tags?

SELECT tags.tag_name, COUNT(*) AS num_of_uses FROM photo_tags JOIN tags ON tags.id = photo_tags.tag_id GROUP BY tags.id ORDER BY num_of_uses DESC LIMIT 5;

-- Request: We have a bot issue and one good way to find potential bots is finding "users" who have liked every photo.

SELECT user_id, COUNT(*) AS user_likes FROM likes GROUP BY user_id HAVING user_likes = (SELECT COUNT(*) FROM photos);