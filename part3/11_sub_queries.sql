
-- a query inside another query

-- runs the inner query first



-- which posts are performing better than average


SELECT 
title,
status,
views
FROM posts
WHERE views > (
    SELECT AVG(views) FROM posts
)
ORDER BY views DESC;