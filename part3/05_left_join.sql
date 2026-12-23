

-- left join - keeps all the rows from the left table 
-- if the right table has the matching data, POSTGRESQL includes it
-- if it doesn't have any matching data, it returns null

-- posts- left table
-- comments- right table

-- not every posts is gonna have a comment
-- some post will have 100 comments while some will have 0

SELECT 
posts.title AS post_title,
comments.body AS comment_body
FROM posts
LEFT JOIN comments
ON posts.id = comments.post_id
ORDER BY posts.title