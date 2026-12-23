

-- inner join returns only the matching rows for both tables

SELECT 
users.name AS author_name,
posts.title AS post_title,
posts.status,
posts.views
FROM posts
INNER JOIN users
-- matching rule
ON posts.user_id = users.id
WHERE status = 'published'
ORDER BY posts.views DESC;
