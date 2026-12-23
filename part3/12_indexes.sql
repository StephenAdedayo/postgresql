

-- index helps postgres find rows faster

-- SELECT -> speed up this particular process

SELECT 
id,
title,
status,
views,
user_id
FROM posts;


SELECT 
id,
title,
status FROM posts
WHERE status = 'published';


-- indexing

-- idx- index
-- posts - table name
-- status - column name

CREATE INDEX IF NOT EXISTS idx_posts_status
ON posts(status);


SELECT 
title,
status,
views
status FROM posts
WHERE status = 'published'
ORDER BY views DESC;

-- Composite index

CREATE INDEX IF NOT EXISTS idx_posts_status
ON posts(status, views DESC);

SELECT 
title,
status,
views
FROM posts
WHERE user_id = (
    SELECT id FROM users WHERE name = 'Trent' 
);

CREATE INDEX IF NOT EXISTS idx_posts_user_id
ON posts(user_id)